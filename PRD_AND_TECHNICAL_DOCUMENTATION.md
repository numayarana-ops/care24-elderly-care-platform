# Care24 Elderly Nursing & Healthcare Assistance Platform

## Product Requirements Document

### Problem

Families often struggle to find verified, available and fairly priced caregivers for elderly relatives. Coordination is usually manual, quality is inconsistent, and families lack a simple way to track service status and care updates.

### Goal

Build a responsive web portal that connects families with verified nurses, caregivers, physiotherapists and attendants for in-home elderly care.

### Primary Users

- Elderly person or family member booking care
- Caregiver, nurse, attendant or physiotherapist accepting care requests
- Admin team verifying caregivers and monitoring service quality

### In Scope

- Responsive website for desktop and mobile
- User registration and login
- Patient profile creation
- Service browsing
- Caregiver profiles with verification details
- Booking and scheduling
- Service status tracking
- Care notes
- Caregiver work queue
- Admin analytics dashboard
- Dataset source transparency

### Out of Scope

- Native mobile app
- Hospital management system integration
- Emergency ambulance dispatch
- Real payment gateway
- Real identity verification provider integration

### Functional Requirements Coverage

| Requirement | Implementation |
| --- | --- |
| Secure user registration and login | Email/password demo auth with bearer token session |
| Patient profile | Patient creation form with age, conditions, mobility and emergency contact |
| Browse services | Services page from backend dataset |
| View caregiver profiles | Caregiver marketplace with qualifications, service areas and ratings |
| Open detailed records | Interactive service and caregiver profile panels with verification and evidence information |
| Book hourly/daily/long-term care | Booking form supports hourly, daily and long-term plans |
| Track service status | Timeline and status badges in tracking dashboard |
| View service history | Bookings dashboard shows current and past records |
| Caregiver availability | Caregiver cards include availability and service areas |
| Accept/reject/update status | Caregiver workspace updates booking status |
| Care notes | Caregiver can add vitals, mood and care note |
| Admin analytics | Admin dashboard shows KPIs, cities, complaints and revenue sample |

## UX Design Notes

- Large typography and high contrast for elderly-friendly readability
- Clear primary navigation with short labels
- Calm green healthcare palette with warm highlights
- Realistic home-healthcare imagery
- No unnecessary animations or distracting decorative UI
- Booking flow kept short: patient, service, caregiver, plan, date, address

## Backend Architecture

The backend uses Node.js native HTTP modules to avoid dependency installation issues during evaluation.

### Structure

```text
server/
  server.js                API server and static file server
  seed.js                  Resets mutable JSON data
  data/                    Active JSON data store
  data.initial/            Reset copy of seed data
public/
  index.html               Frontend shell
  styles.css               Responsive design system
  app.js                   Frontend application logic
```

### Data Entities

- Users
- Patients
- Caregivers
- Services
- Bookings
- Care notes
- Complaints
- Trusted sources

### API

All responses are JSON except frontend static files.

```text
GET    /api/health
POST   /api/auth/login
POST   /api/auth/register
GET    /api/services
GET    /api/caregivers
GET    /api/patients
POST   /api/patients
GET    /api/bookings
POST   /api/bookings
PATCH  /api/bookings/:id/status
POST   /api/bookings/:id/notes
GET    /api/admin/analytics
GET    /api/sources
```

## Security Model

This is a demonstration system, so authentication is intentionally lightweight.

Production recommendations:

- Replace demo password storage with bcrypt/Argon2 hashing
- Use JWT or secure server sessions
- Add HTTPS-only cookies
- Add audit logs for health-data access
- Encrypt sensitive patient records at rest
- Add role-based middleware per endpoint
- Integrate real KYC, license and police-verification workflows

## Performance Notes

- Frontend is static and lightweight
- No external framework bundle required
- API reads small JSON datasets quickly
- Suitable for demo and evaluation use

Production recommendations:

- Move persistence to PostgreSQL or MongoDB
- Add indexes for city, service, caregiver availability and booking status
- Add Redis caching for public service and caregiver listings
- Add pagination for large provider marketplaces

## Dataset Notes

The platform includes two data types:

- Official-source reference data: WHO, CDC STEADI, NIH/NIA source metadata
- Synthetic operational data: caregivers, patients, bookings, ratings, earnings and complaints

Official references include Government of India NPHCE, WHO ICOPE, WHO integrated-care nursing guidance, CDC STEADI and older-adult fall data, and NIH/NIA ageing-in-place guidance.

This avoids using private medical or identity data while still making the project realistic.

## KPIs Implemented

- Registered users
- Verified caregivers
- Active service cities
- Booking completion rate
- Average response time
- User satisfaction score
- Monthly active users
- Open complaints
- Sample monthly revenue

## Future Enhancements

- Online payments
- Insurance support
- Mobile app
- Teleconsultation
- Medication reminders
- Emergency SOS
- AI-assisted caregiver matching
- Family WhatsApp/SMS notifications
