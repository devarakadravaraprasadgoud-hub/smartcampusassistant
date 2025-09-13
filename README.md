# Campus Information AI Chatbot

A comprehensive AI-powered campus assistant that provides instant access to campus information including schedules, facilities, dining, library services, and administrative procedures.

## 🌟 Features

### Core Functionality
- **Natural Language Processing**: Handle diverse query formats and conversational styles
- **Intent Recognition**: Accurately identify user requests across multiple categories
- **Context Awareness**: Maintain conversation context for follow-up questions
- **Multi-turn Conversations**: Support complex queries requiring multiple exchanges
- **Real-time Chat**: WebSocket-based real-time communication

### Information Categories
- **Academic Schedules**: Class schedules, exam dates, academic calendar
- **Campus Facilities**: Building locations, room booking, parking information
- **Dining Services**: Menus, hours, dietary restrictions, meal plans
- **Library Services**: Book availability, study room booking, research assistance
- **Administrative Procedures**: Registration, transcripts, financial aid

### User Interface
- **Responsive Design**: Mobile-first approach for all devices
- **Modern Chat Interface**: Intuitive conversation UI with typing indicators
- **Quick Actions**: Predefined buttons for common queries
- **User Authentication**: Secure login and registration system
- **Admin Dashboard**: Content management and analytics

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ and npm
- PostgreSQL 15+
- Redis (optional, for caching)
- OpenAI API key (for AI functionality)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd campus-ai-chatbot
   ```

2. **Install dependencies**
   ```bash
   npm run install-all
   ```

3. **Set up environment variables**
   ```bash
   # Copy environment template
   cp server/env.example server/.env
   
   # Edit server/.env with your configuration
   DATABASE_URL="postgresql://username:password@localhost:5432/campus_chatbot"
   OPENAI_API_KEY="your-openai-api-key"
   JWT_SECRET="your-super-secret-jwt-key"
   ```

4. **Set up the database**
   ```bash
   cd server
   npx prisma migrate dev
   npx prisma db seed
   ```

5. **Start the development servers**
   ```bash
   # From the root directory
   npm run dev
   ```

   This will start:
   - Backend API server on http://localhost:5000
   - Frontend React app on http://localhost:3000

### Docker Setup

1. **Build and start with Docker Compose**
   ```bash
   docker-compose up --build
   ```

2. **Access the application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000
   - Database: localhost:5432

## 🏗️ Architecture

### Backend (Node.js + Express)
- **API Layer**: RESTful APIs for data retrieval and management
- **Database**: PostgreSQL with Prisma ORM
- **Authentication**: JWT-based authentication
- **Real-time**: Socket.io for live chat
- **AI Integration**: OpenAI GPT-4 for natural language processing

### Frontend (React + TypeScript)
- **UI Framework**: React 18 with TypeScript
- **Styling**: Tailwind CSS for responsive design
- **State Management**: React Context for authentication and socket management
- **Routing**: React Router for navigation
- **Real-time**: Socket.io client for live updates

### Database Schema
The application uses a comprehensive PostgreSQL schema with the following main entities:
- Users and Authentication
- Chat Sessions and Messages
- Academic Information (Departments, Courses, Faculty, Schedules)
- Campus Facilities (Buildings, Rooms, Parking)
- Dining Services (Locations, Menus, Meal Plans)
- Library Services (Branches, Resources, Study Rooms)
- Administrative Procedures

## 📚 API Documentation

### Authentication Endpoints
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `GET /api/auth/profile` - Get user profile
- `PUT /api/auth/profile` - Update user profile

### Chat Endpoints
- `GET /api/chat/history` - Get chat history
- `POST /api/chat/message` - Send message and get AI response
- `DELETE /api/chat/history` - Clear chat history
- `GET /api/chat/suggestions` - Get suggested queries

### Academic Endpoints
- `GET /api/academic/departments` - Get all departments
- `GET /api/academic/courses` - Get courses
- `GET /api/academic/calendar` - Get academic calendar events
- `GET /api/academic/faculty` - Get faculty information

### Facilities Endpoints
- `GET /api/facilities/buildings` - Get campus buildings
- `GET /api/facilities/rooms/available` - Get available rooms
- `POST /api/facilities/rooms/:id/book` - Book a room
- `GET /api/facilities/parking` - Get parking information

### Dining Endpoints
- `GET /api/dining/locations` - Get dining locations
- `GET /api/dining/menu` - Get menu items
- `GET /api/dining/meal-plans` - Get meal plans
- `GET /api/dining/status` - Get current dining status

### Library Endpoints
- `GET /api/library/branches` - Get library branches
- `GET /api/library/resources/search` - Search library resources
- `GET /api/library/study-rooms/available` - Get available study rooms
- `POST /api/library/study-rooms/:id/book` - Book a study room

### Admin Endpoints
- `GET /api/admin/stats` - Get admin dashboard statistics
- `GET /api/admin/users` - Get user management data
- `GET /api/admin/chat-sessions` - Get chat session analytics

## 🤖 AI Integration

The chatbot uses OpenAI's GPT-4 for natural language processing. The system:

1. **Processes user queries** with context from the campus database
2. **Retrieves relevant information** based on the query intent
3. **Generates contextual responses** using the AI model
4. **Maintains conversation context** for follow-up questions

### Customization
- Fine-tune responses for campus-specific terminology
- Add custom entity recognition for buildings, courses, and staff
- Implement sentiment analysis for user satisfaction monitoring
- Create custom intent classification for query routing

## 🔧 Configuration

### Environment Variables

#### Server Configuration
```bash
DATABASE_URL="postgresql://username:password@localhost:5432/campus_chatbot"
JWT_SECRET="your-super-secret-jwt-key"
OPENAI_API_KEY="your-openai-api-key"
PORT=5000
NODE_ENV="development"
CLIENT_URL="http://localhost:3000"
```

#### Client Configuration
```bash
REACT_APP_API_URL="http://localhost:5000/api"
REACT_APP_SOCKET_URL="http://localhost:5000"
```

### Database Configuration
The application uses Prisma as the ORM. Key configuration files:
- `server/prisma/schema.prisma` - Database schema definition
- `server/prisma/seed.js` - Sample data seeding
- `server/prisma/migrations/` - Database migrations

## 🧪 Testing

### Running Tests
```bash
# Backend tests
cd server
npm test

# Frontend tests
cd client
npm test
```

### Test Coverage
- Unit tests for API endpoints
- Integration tests for AI response accuracy
- User acceptance testing scenarios
- Load testing for high-traffic scenarios

## 📊 Monitoring and Analytics

### Admin Dashboard
- User engagement metrics
- Query resolution accuracy
- Response time analytics
- System usage patterns

### Performance Metrics
- Response time under 2 seconds for 95% of queries
- 99.5% uptime availability
- Support for 500 concurrent users
- Scalable architecture for peak periods

## 🔒 Security

### Authentication & Authorization
- JWT-based authentication
- Role-based access control (Student, Staff, Admin)
- Secure API endpoints with rate limiting
- Password hashing with bcrypt

### Data Protection
- Data encryption for sensitive information
- FERPA compliance for student information
- Regular security audits and updates
- User consent for data collection

## 🚀 Deployment

### Production Deployment
1. **Set up production database**
2. **Configure environment variables**
3. **Build and deploy with Docker**
4. **Set up SSL certificates**
5. **Configure load balancing**

### Cloud Deployment Options
- **AWS**: EC2, RDS, ElastiCache, S3
- **Google Cloud**: Compute Engine, Cloud SQL, Memorystore
- **Azure**: Virtual Machines, Database, Redis Cache

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation wiki

## 🗺️ Roadmap

### Phase 1: Core Functionality ✅
- Basic chat interface
- Campus information categories
- User authentication
- Admin dashboard

### Phase 2: Advanced Features 🚧
- Advanced AI capabilities
- Room booking system
- Personalized recommendations
- Mobile app

### Phase 3: Integration 📋
- Campus system integration
- Predictive assistance
- Proactive notifications
- Analytics dashboard

### Phase 4: Enhancement 📋
- Voice interface
- Multi-language support
- Advanced analytics
- Third-party integrations

---

**Built with ❤️ for the campus community**
