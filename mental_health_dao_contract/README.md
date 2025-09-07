# Mental Health Support Token Economy

> A decentralized platform incentivizing mental health support through blockchain technology

[![Stacks](https://img.shields.io/badge/Built%20on-Stacks-5546FF?style=flat-square)](https://stacks.co/)
[![Clarity](https://img.shields.io/badge/Language-Clarity-orange?style=flat-square)](https://clarity-lang.org/)
[![License](https://img.shields.io/badge/License-MIT-blue?style=flat-square)](LICENSE)

## 🎯 Mission

Breaking down barriers to mental health support by creating a decentralized, incentivized ecosystem where peer support is rewarded, professional services are accessible, and community wellness is prioritized.

## 🌟 The Problem We're Solving

- **Accessibility**: Traditional mental health services are expensive and often inaccessible
- **Stigma**: Many people hesitate to seek help due to social stigma
- **Sustainability**: Support systems lack sustainable incentive mechanisms
- **Quality**: Difficulty ensuring quality in peer support networks
- **Professional Gap**: Limited connection between peers and verified professionals

## 💡 Our Solution

A blockchain-based token economy that:
- **Rewards** community members for providing peer support
- **Verifies** support quality through recipient confirmation
- **Connects** users with verified mental health professionals
- **Incentivizes** long-term community participation
- **Tracks** reputation and builds trust within the network

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Peer Support  │    │  Professional   │    │   Token Economy │
│     System      │◄──►│    Services     │◄──►│   (WELL Token)  │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                        │                        │
         └────────────────────────┼────────────────────────┘
                                  │
                    ┌─────────────────┐
                    │ User Profiles & │
                    │   Reputation    │
                    └─────────────────┘
```

## 🔧 Technical Stack

- **Blockchain**: Stacks (Bitcoin's Layer 2)
- **Smart Contract Language**: Clarity
- **Token Standard**: SIP-010 (Stacks Improvement Proposal)
- **Consensus**: Proof of Transfer (PoX)

## 📋 Features

### 🪙 WELL Token Economy
- **Native Token**: WellnessToken (WELL) with 6 decimal places
- **Welcome Bonus**: 1 WELL token for new users
- **Support Rewards**: Earn tokens for verified peer support
- **Service Payments**: Pay for professional mental health services
- **Provider Bonuses**: 10% bonus tokens for service completion

### 👥 Community Features
- **User Registration**: Simple onboarding with reputation tracking
- **Peer Support Logging**: Record and verify support sessions
- **Professional Verification**: Admin-verified mental health professionals
- **Reputation System**: Build trust through consistent, quality support

### 🏥 Professional Services
- **Service Marketplace**: Professionals can list services with token pricing
- **Booking System**: Users can book and pay for services with tokens
- **Quality Assurance**: Completion tracking and bonus incentives

### 📊 Analytics & Governance
- **Platform Statistics**: Track users, sessions, services, and token supply
- **Transparency**: All transactions and reputation changes are on-chain
- **Admin Controls**: Owner functions for platform management

## 🚀 Getting Started

### Prerequisites
- [Stacks CLI](https://docs.hiro.so/stacks-cli)
- [Clarinet](https://github.com/hirosystems/clarinet) (for testing)
- Node.js (for frontend development)

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/your-org/mental-health-token-economy.git
cd mental-health-token-economy
```

2. **Install dependencies**
```bash
npm install
```

3. **Set up Clarinet project**
```bash
clarinet new mental-health-platform
cd mental-health-platform
```

4. **Deploy the contract**
```bash
clarinet deploy --testnet
```

### Quick Start Guide

#### For Community Members
1. **Register**: Call `register-user()` to join the platform
2. **Provide Support**: Help community members and log sessions
3. **Verify Sessions**: Recipients verify legitimate support
4. **Earn Tokens**: Receive WELL tokens for verified support
5. **Access Services**: Use tokens for professional services

#### For Mental Health Professionals
1. **Register**: Create a user account
2. **Get Verified**: Contact admin for professional verification
3. **Create Services**: List your services with token pricing
4. **Receive Bookings**: Accept token payments for services
5. **Complete Services**: Mark services complete and earn bonuses

## 📖 Smart Contract API

### Core Functions

#### User Management
```clarity
;; Register as a new user
(register-user)

;; Get user profile information
(get-user-profile (user principal))

;; Verify a user as a mental health professional (admin only)
(verify-professional (user principal))
```

#### Support System
```clarity
;; Log a peer support session
(log-support-session (recipient principal) (session-type (string-ascii 50)) (tokens-earned uint))

;; Verify a support session (recipient only)
(verify-support-session (session-id uint))

;; Get support session details
(get-support-session (session-id uint))
```

#### Professional Services
```clarity
;; Create a new service offering (verified professionals only)
(create-service (service-type (string-ascii 100)) (token-cost uint) (description (string-utf8 500)))

;; Book a professional service
(book-service (service-id uint))

;; Complete a service booking (provider only)
(complete-service (booking-id uint))
```

#### Token Operations
```clarity
;; Transfer tokens between users
(transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))

;; Get token balance
(get-balance (owner principal))

;; Get platform statistics
(get-platform-stats)
```

## 🔒 Security Features

- **Role-Based Access**: Different permissions for users, professionals, and admins
- **Verification System**: Support sessions require recipient confirmation
- **Balance Checks**: Prevent overdraft and ensure sufficient tokens
- **Professional Verification**: Only verified professionals can offer services
- **Owner Controls**: Administrative functions restricted to contract owner

## 🌍 Use Cases

### Mental Health Support Groups
- Online communities can implement token rewards for peer support
- Members earn tokens for participating in group sessions
- Professional moderators can be compensated with tokens

### Educational Institutions
- Students can earn tokens for peer counseling and support
- Campus mental health services can be accessed with tokens
- Incentivize mental health awareness programs

### Corporate Wellness Programs
- Employees earn tokens for supporting colleagues
- Access to employee assistance programs through token payments
- Gamify mental health initiatives within organizations

### Healthcare Systems
- Supplement traditional mental health services with peer support
- Create pathways from peer support to professional care
- Track and incentivize community mental health initiatives

## 🔮 Roadmap

### Phase 1: Core Platform ✅
- [x] Smart contract development
- [x] Token economy implementation
- [x] User registration and profiles
- [x] Support session logging
- [x] Professional service marketplace

### Phase 2: Enhanced Features 🔄
- [ ] Web application frontend
- [ ] Mobile app development
- [ ] Integration with mental health assessment tools
- [ ] Advanced reputation algorithms
- [ ] Multi-language support

### Phase 3: Ecosystem Growth 📈
- [ ] Partnership with mental health organizations
- [ ] Integration with existing platforms
- [ ] Community governance implementation
- [ ] Advanced analytics and insights
- [ ] Regulatory compliance framework

### Phase 4: Scale & Sustainability 🌐
- [ ] Cross-chain compatibility
- [ ] AI-powered matching algorithms
- [ ] Global accessibility features
- [ ] Research and impact measurement
- [ ] Open-source ecosystem development

## 🤝 Contributing

We welcome contributions from developers, mental health professionals, and community advocates!

### Development
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Areas for Contribution
- **Smart Contract Security**: Audit and improve contract security
- **Frontend Development**: Build user interfaces and experiences
- **Mental Health Expertise**: Provide guidance on best practices
- **Documentation**: Improve guides and documentation
- **Testing**: Develop comprehensive test suites

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## ⚠️ Important Disclaimers

- **Not a Replacement**: This platform supplements but does not replace professional mental health care
- **Seek Professional Help**: Always consult qualified professionals for serious mental health concerns
- **Privacy**: Ensure compliance with healthcare privacy regulations (HIPAA, GDPR)
- **Beta Software**: This is experimental software - use at your own risk

## 🆘 Support & Resources

- **Documentation**: [docs.mentalhealth-token.org](https://docs.mentalhealth-token.org)
- **Community**: [Discord](https://discord.gg/mental-health-token)
- **Issues**: [GitHub Issues](https://github.com/your-org/mental-health-token-economy/issues)
- **Crisis Support**: If you're in crisis, contact your local emergency services or crisis hotline

### Mental Health Resources
- **National Suicide Prevention Lifeline**: 988 (US)
- **Crisis Text Line**: Text HOME to 741741
- **International Association for Suicide Prevention**: [https://www.iasp.info/resources/Crisis_Centres/](https://www.iasp.info/resources/Crisis_Centres/)

## 🙏 Acknowledgments

- The Stacks Foundation for blockchain infrastructure
- Mental health advocates and professionals who provided guidance
- Open-source contributors and the broader blockchain community
- Everyone working to make mental health support more accessible

---

**Together, we can build a more supportive and accessible mental health ecosystem.**

*Made with ❤️ for mental health awareness and community support*