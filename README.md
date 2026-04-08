# Smart Attendance App

A React Native (Expo) mobile app for automated attendance tracking using face recognition.

---

## Features

- Face enrollment and recognition via on-device AI
- Role-based access — Admin and User flows
- Real-time attendance records synced with Supabase
- Admin dashboard with reports and issue management
- Attendance issue reporting by users

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | React Native + Expo (SDK 53) |
| Navigation | Expo Router (file-based) |
| Backend | Supabase (Postgres + Auth) |
| Face AI | TensorFlow.js + face-api.js |
| UI | React Native Paper |

## Project Structure

```
SmartAttendanceApp/
├── app/                    # Screens (file-based routing)
│   ├── index.js            # Welcome / role selection
│   ├── login-admin.js
│   ├── login-user.js
│   ├── admin-dashboard.js
│   ├── user-dashboard.js
│   ├── face-enroll.js
│   ├── face-auth.js
│   ├── attendance-records.js
│   ├── my-attendance.js
│   ├── attendance-issues.js
│   └── report-issue.js
├── services/
│   ├── supabase.js         # Supabase client
│   └── face.js             # Face detection helpers
├── assets/
│   └── models/             # Bundled TF.js model weights
├── components/             # Shared UI components
└── utils/                  # Utility functions
```

## Getting Started

### Prerequisites

- Node.js 18+
- Expo CLI: `npm install -g expo-cli`
- Android Studio or Xcode (for native builds)

### Installation

```bash
git clone <repo-url>
cd SmartAttendanceApp
npm install
```

### Environment Setup

Create a `.env` file in the project root:

```env
SUPABASE_URL=your_supabase_project_url
SUPABASE_ANON_KEY=your_supabase_anon_key
```

> Never commit your `.env` file. It is already in `.gitignore`.

### Download AI Models

```powershell
./download-models.ps1
```

### Run

```bash
# Start Expo dev server
npm start

# Android
npm run android

# iOS
npm run ios
```

## Contributing

1. Fork the repo
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Commit your changes: `git commit -m "feat: add your feature"`
4. Push and open a Pull Request

## License

MIT
