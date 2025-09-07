;; Mental Health Support Token Economy Smart Contract
;; A decentralized platform for incentivizing mental health support and professional services

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-insufficient-tokens (err u102))
(define-constant err-invalid-amount (err u103))
(define-constant err-already-exists (err u104))
(define-constant err-unauthorized (err u105))

;; Token name and symbol
(define-fungible-token wellness-token)

;; Data Variables
(define-data-var token-name (string-ascii 32) "WellnessToken")
(define-data-var token-symbol (string-ascii 10) "WELL")
(define-data-var token-uri (optional (string-utf8 256)) none)
(define-data-var total-supply uint u0)

;; Data Maps
(define-map user-profiles 
  { user: principal }
  { 
    reputation-score: uint,
    total-support-given: uint,
    total-support-received: uint,
    professional-verified: bool,
    join-date: uint
  }
)

(define-map support-sessions
  { session-id: uint }
  {
    supporter: principal,
    recipient: principal,
    session-type: (string-ascii 50),
    tokens-earned: uint,
    timestamp: uint,
    verified: bool
  }
)

(define-map professional-services
  { service-id: uint }
  {
    provider: principal,
    service-type: (string-ascii 100),
    token-cost: uint,
    description: (string-utf8 500),
    active: bool
  }
)

(define-map service-bookings
  { booking-id: uint }
  {
    client: principal,
    service-id: uint,
    tokens-paid: uint,
    status: (string-ascii 20),
    booking-time: uint
  }
)

;; Counters
(define-data-var session-counter uint u0)
(define-data-var service-counter uint u0)
(define-data-var booking-counter uint u0)

;; Token Functions
(define-public (transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
  (begin
    (asserts! (is-eq tx-sender sender) err-unauthorized)
    (ft-transfer? wellness-token amount sender recipient)
  )
)

(define-read-only (get-balance (owner principal))
  (ok (ft-get-balance wellness-token owner))
)

(define-read-only (get-total-supply)
  (ok (ft-get-supply wellness-token))
)

(define-read-only (get-token-info)
  (ok {
    name: (var-get token-name),
    symbol: (var-get token-symbol),
    decimals: u6,
    total-supply: (ft-get-supply wellness-token)
  })
)

;; User Profile Functions
(define-public (register-user)
  (let ((user tx-sender))
    (asserts! (is-none (map-get? user-profiles { user: user })) err-already-exists)
    (map-set user-profiles
      { user: user }
      {
        reputation-score: u100,
        total-support-given: u0,
        total-support-received: u0,
        professional-verified: false,
        join-date: stacks-block-height
      }
    )
    ;; Increment user count
    (var-set user-count (+ (var-get user-count) u1))
    ;; Mint welcome tokens
    (ft-mint? wellness-token u1000000 user)
  )
)

(define-public (verify-professional (user principal))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (match (map-get? user-profiles { user: user })
      profile (begin
        (map-set user-profiles
          { user: user }
          (merge profile { professional-verified: true })
        )
        (ok true)
      )
      err-not-found
    )
  )
)

(define-read-only (get-user-profile (user principal))
  (map-get? user-profiles { user: user })
)

;; Support Session Functions
(define-public (log-support-session (recipient principal) (session-type (string-ascii 50)) (tokens-earned uint))
  (let (
    (session-id (+ (var-get session-counter) u1))
    (supporter tx-sender)
  )
    (asserts! (> tokens-earned u0) err-invalid-amount)
    (asserts! (not (is-eq supporter recipient)) err-unauthorized)
    
    ;; Create session record
    (map-set support-sessions
      { session-id: session-id }
      {
        supporter: supporter,
        recipient: recipient,
        session-type: session-type,
        tokens-earned: tokens-earned,
        timestamp: stacks-block-height,
        verified: false
      }
    )
    
    ;; Update counter
    (var-set session-counter session-id)
    
    ;; Mint tokens to supporter
    (ft-mint? wellness-token tokens-earned supporter)
  )
)

(define-public (verify-support-session (session-id uint))
  (match (map-get? support-sessions { session-id: session-id })
    session (begin
      (asserts! (is-eq tx-sender (get recipient session)) err-unauthorized)
      (asserts! (not (get verified session)) err-already-exists)
      
      ;; Mark as verified
      (map-set support-sessions
        { session-id: session-id }
        (merge session { verified: true })
      )
      
      ;; Update supporter profile
      (match (map-get? user-profiles { user: (get supporter session) })
        supporter-profile (map-set user-profiles
          { user: (get supporter session) }
          (merge supporter-profile { 
            total-support-given: (+ (get total-support-given supporter-profile) u1),
            reputation-score: (+ (get reputation-score supporter-profile) u10)
          })
        )
        false
      )
      
      ;; Update recipient profile
      (match (map-get? user-profiles { user: (get recipient session) })
        recipient-profile (map-set user-profiles
          { user: (get recipient session) }
          (merge recipient-profile { 
            total-support-received: (+ (get total-support-received recipient-profile) u1)
          })
        )
        false
      )
      
      (ok true)
    )
    err-not-found
  )
)

(define-read-only (get-support-session (session-id uint))
  (map-get? support-sessions { session-id: session-id })
)

;; Professional Service Functions
(define-public (create-service (service-type (string-ascii 100)) (token-cost uint) (description (string-utf8 500)))
  (let (
    (service-id (+ (var-get service-counter) u1))
    (provider tx-sender)
  )
    (asserts! (> token-cost u0) err-invalid-amount)
    
    ;; Check if user is verified professional
    (asserts! 
      (match (map-get? user-profiles { user: provider })
        profile (get professional-verified profile)
        false
      ) 
      err-unauthorized
    )
    
    ;; Create service
    (map-set professional-services
      { service-id: service-id }
      {
        provider: provider,
        service-type: service-type,
        token-cost: token-cost,
        description: description,
        active: true
      }
    )
    
    ;; Update counter
    (var-set service-counter service-id)
    (ok service-id)
  )
)

(define-public (book-service (service-id uint))
  (let (
    (booking-id (+ (var-get booking-counter) u1))
    (client tx-sender)
  )
    (match (map-get? professional-services { service-id: service-id })
      service (begin
        (asserts! (get active service) err-not-found)
        (asserts! (>= (ft-get-balance wellness-token client) (get token-cost service)) err-insufficient-tokens)
        
        ;; Transfer tokens to provider
        (try! (ft-transfer? wellness-token (get token-cost service) client (get provider service)))
        
        ;; Create booking record
        (map-set service-bookings
          { booking-id: booking-id }
          {
            client: client,
            service-id: service-id,
            tokens-paid: (get token-cost service),
            status: "booked",
            booking-time: stacks-block-height
          }
        )
        
        ;; Update counter
        (var-set booking-counter booking-id)
        (ok booking-id)
      )
      err-not-found
    )
  )
)

(define-public (complete-service (booking-id uint))
  (match (map-get? service-bookings { booking-id: booking-id })
    booking (begin
      (match (map-get? professional-services { service-id: (get service-id booking) })
        service (begin
          (asserts! (is-eq tx-sender (get provider service)) err-unauthorized)
          (asserts! (is-eq (get status booking) "booked") err-unauthorized)
          
          ;; Update booking status
          (map-set service-bookings
            { booking-id: booking-id }
            (merge booking { status: "completed" })
          )
          
          ;; Reward provider with bonus tokens
          (ft-mint? wellness-token (/ (get tokens-paid booking) u10) (get provider service))
        )
        err-not-found
      )
    )
    err-not-found
  )
)

(define-read-only (get-service (service-id uint))
  (map-get? professional-services { service-id: service-id })
)

(define-read-only (get-booking (booking-id uint))
  (map-get? service-bookings { booking-id: booking-id })
)

;; Admin Functions
(define-public (mint-tokens (amount uint) (recipient principal))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (ft-mint? wellness-token amount recipient)
  )
)

(define-public (set-token-uri (new-uri (string-utf8 256)))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (var-set token-uri (some new-uri))
    (ok true)
  )
)

;; Additional data variable to track user count
(define-data-var user-count uint u0)

;; Read-only functions for statistics
(define-read-only (get-platform-stats)
  (ok {
    total-users: (var-get user-count),
    total-sessions: (var-get session-counter),
    total-services: (var-get service-counter),
    total-bookings: (var-get booking-counter),
    total-tokens-supply: (ft-get-supply wellness-token)
  })
)

;; Initialize contract
(begin
  (ft-mint? wellness-token u10000000 contract-owner)
)