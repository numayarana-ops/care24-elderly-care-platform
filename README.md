# Care24 Elderly Nursing & Healthcare Assistance Platform

A complete full-stack web application for connecting families with verified elderly-care professionals: nurses, caregivers, physiotherapists, and attendants.

## What Is Included

- Responsive professional frontend with role-based screens
- Native Node.js backend API with no external dependencies
- Booking workflow, patient profiles, caregiver marketplace, service tracking, care notes, admin analytics
- Seeded demo dataset for services, caregivers, bookings, patients, complaints, and KPIs
- Source transparency panel referencing WHO, CDC STEADI, and NIH/NIA guidance
- JSON persistence for created users, patients, bookings, and status updates
- Finished marketing/product sections: trust promise, role modules, recovery story, testimonials, FAQ, and footer
- Built-in Care24 Assist chatbot for service selection, pricing, booking help, tracking and admin demo guidance
- Additional premium polish: service notice bar, trust safeguards, live care board, pricing cards, city coverage section, and stronger responsive presentation
- Clickable service cards with full duration, qualification, pricing, safety and evidence detail panels
- Clickable caregiver cards with experience, reviews, visits, rates, availability, verification record, capabilities, languages and service areas
- Expanded directory with eight synthetic caregiver profiles across multiple Indian cities and specialties
- Eight transparent data-source records, including India NPHCE, WHO ICOPE, WHO nursing guidance, CDC fall data and NIH/NIA ageing-in-place guidance
- Refined public-facing copy and visual system with direct healthcare language, restrained card styling, fewer decorative pills, and no portfolio-style claims

## Important Data Note

The caregiver names, cities, booking records, patients, ratings, and earnings are realistic demo data for project evaluation only. They are not real medical professionals or real patients.

The health and ageing guidance used to shape service categories, care risks, and safety indicators is referenced in `server/data/trusted-sources.json` from:

- World Health Organization: Ageing and Health
- CDC STEADI: Older Adult Fall Prevention
- National Institute on Aging / NIH: Caregiving and ageing-in-place information
- Government of India, DGHS: National Programme for Health Care of the Elderly
- WHO: Integrated Care for Older People approach and nursing manual
- CDC: Current older-adult falls data and STEADI resources

This split keeps the project ethical: real public-health source references, synthetic private-person records.

## Run Locally

Requires Node.js 18+.

If `npm` is available:

```bash
npm start
```

If Windows says `npm` is not recognized, use the included launcher instead:

```powershell
.\start-care24.ps1
```

Or double-click:

```text
start-care24.bat
```

Then open:

```text
http://localhost:4000
```

## Publish for Submission

### GitHub

1. Create a new public repository named `care24-elderly-care-platform` at https://github.com/new.
2. Upload all files from this project folder, keeping the `public` and `server` folders intact.
3. Confirm that `README.md` appears on the repository homepage.

Your form link will be:

```text
https://github.com/YOUR_USERNAME/care24-elderly-care-platform
```

### Render

1. Sign in at https://dashboard.render.com using GitHub.
2. Choose **New +**, then **Blueprint**.
3. Select the `care24-elderly-care-platform` repository.
4. Render will read `render.yaml`. Approve the service and wait for the status to become Live.

Your deployed application link will look like:

```text
https://care24-elderly-care-platform.onrender.com
```

Your detailed report link will be:

```text
https://care24-elderly-care-platform.onrender.com/project-report.html
```

See `SUBMISSION_LINKS.md` for the feedback-video outline and final validation checklist.

If port 4000 is busy:

```bash
PORT=4100 npm start
```

On Windows PowerShell:

```powershell
$env:PORT=4100; npm start
```

## Demo Login Accounts

| Role | Email | Password |
| --- | --- | --- |
| Family | family@care24.test | demo123 |
| Caregiver | caregiver@care24.test | demo123 |
| Admin | admin@care24.test | demo123 |

You can also register a new family account from the website.

## API Overview

- `GET /api/health`
- `POST /api/auth/login`
- `POST /api/auth/register`
- `GET /api/services`
- `GET /api/caregivers`
- `GET /api/patients`
- `POST /api/patients`
- `GET /api/bookings`
- `POST /api/bookings`
- `PATCH /api/bookings/:id/status`
- `POST /api/bookings/:id/notes`
- `GET /api/admin/analytics`
- `GET /api/sources`

## Suggested Submission Talking Points

- Clear role-based access model: family, caregiver, admin
- Elderly-friendly UI with large readable typography, high contrast, and simple task paths
- No emergency ambulance feature in Phase 1, matching project constraints
- Evidence-informed care categories and fall-risk awareness
- Scalable backend structure: API routes, JSON store, seed data, frontend separated from server
