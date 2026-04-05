# Render Deployment Guide - TripEase Ghana

## Overview

This project is a **monorepo** with both backend (Node.js/Express) and frontend (React/Vite). For Render deployment, you'll need to set up two separate services that communicate with each other.

---

## Step 1: Prepare Your Repository

1. **Push to GitHub** (if not already done)
   - Ensure all code is committed and pushed
   - Your repo should have this structure:
     ```
     /backend
       /src
         app.js
         server.js
         config/
         controllers/
         routes/
       package.json
     /src
       App.tsx
       main.tsx
     package.json
     render.yaml (NEW - included in this setup)
     Procfile (NEW - included in this setup)
     ```

2. **Verify .env files are NOT committed**
   - Check `.gitignore` includes `backend/.env`
   - Check `.gitignore` includes `*.env`

---

## Step 2: Create Render Account & Connect GitHub

1. Go to [render.com](https://render.com)
2. Sign up / Login
3. Go to **Dashboard**
4. Click **New +** → **Web Service**
5. Connect your GitHub account
6. Select your `Project Work` repository
7. Click **Connect**

---

## Step 3: Configure Backend Service

### 3A: Basic Settings
- **Name:** `tripease-api`
- **Environment:** Node
- **Plan:** Free or Starter (as desired)
- **Build Command:** 
  ```bash
  cd backend && npm install
  ```
- **Start Command:**
  ```bash
  cd backend && node src/server.js
  ```

### 3B: Add Environment Variables

Click **Environment** tab and add these variables:

| Key | Value | Scope |
|-----|-------|-------|
| `NODE_ENV` | `production` | Service |
| `PORT` | `3001` | Service |
| `DATABASE_URL` | Your PostgreSQL URL | Shared* |
| `JWT_SECRET` | Generate a random string | Shared* |
| `JWT_REFRESH_SECRET` | Generate another random string | Shared* |
| `RESEND_API_KEY` | Your Resend API key | Shared* |

**Marked with \* should be "Shared" scope so frontend can reference them if needed**

### 3C: Get PostgreSQL Connection String

**Option 1: Use Render PostgreSQL**
1. In Render dashboard, go to **PostgreSQL**
2. Click **New +** → **PostgreSQL**
3. Fill in:
   - **Name:** `tripease-db`
   - **Database:** `tripease`
   - **User:** `tripease_user`
   - **Region:** Same as your services
   - **Plan:** Free or Starter
4. Once created, copy the **Internal Database URL**
5. Add to your backend service as `DATABASE_URL`

**Option 2: Use External PostgreSQL**
- If you have an existing PostgreSQL provider, paste the connection string

### 3D: Deploy Backend
1. Click **Create Web Service**
2. Render will start the build process
3. Wait for deployment to complete (should say "Live")
4. Note the backend URL: `https://tripease-api.onrender.com` (your-service-url format)

---

## Step 4: Configure Frontend Service

### 4A: Create New Web Service
1. Go to Render Dashboard
2. Click **New +** → **Web Service**
3. Select the same GitHub repository
4. Fill in settings:

| Setting | Value |
|---------|-------|
| **Name** | `tripease-web` |
| **Environment** | Node |
| **Plan** | Free or Starter |
| **Root Directory** | (leave empty) |
| **Build Command** | `npm install && npm run build` |
| **Start Command** | `npm run preview` |

### 4B: Add Environment Variables

| Key | Value | Notes |
|-----|-------|-------|
| `NODE_ENV` | `production` | |
| `VITE_API_URL` | `https://tripease-api.onrender.com` | Use your actual backend URL |

### 4C: Deploy Frontend
1. Click **Create Web Service**
2. Render will build and deploy
3. Once complete, note the frontend URL: `https://tripease-web.onrender.com`

---

## Step 5: Database Setup

### 5A: Run Migrations
1. Go to your backend service on Render
2. Click **Shell**
3. Run migrations:
   ```bash
   cd /opt/render/project && cd backend
   npm run migrate
   ```
   Or if migrate doesn't exist:
   ```bash
   node src/migrations/runner.js
   ```

### 5B: Seed Initial Data (Optional)
```bash
node seed_data.js
```

---

## Step 6: Testing Deployment

### 6A: Test Backend API
Open browser to: `https://tripease-api.onrender.com/api/health`
- Should return: `{"status":"ok"}`

### 6B: Test Frontend
Open browser to: `https://tripease-web.onrender.com`
- Should load the TripEase app

### 6C: Test API Communication
1. In browser, go to frontend URL
2. Open **DevTools** (F12)
3. Go to **Network** tab
4. Try to login
5. Should see API calls to `/api/auth/login`
6. Should NOT see 404 errors (might see 401 if credentials wrong, that's OK)

---

## Step 7: Troubleshooting

### Build Fails
1. Check **Logs** tab in Render
2. Look for error messages
3. Common issues:
   - Missing dependencies: Run `npm install` locally, ensure `package-lock.json` is committed
   - Wrong Node version: Update package.json `"engines"` field
   - Environment variables missing: Check Environment tab

### Database Connection Error
1. Verify `DATABASE_URL` is set correctly
2. Check if PostgreSQL service is running (green status)
3. Test connection string locally first

### Frontend Can't Reach Backend
1. Verify `VITE_API_URL` points to correct backend URL
2. Check backend service logs for incoming requests
3. Verify CORS is enabled in backend (`app.js`)

### Stuck on "Building"
1. Click **Logs** to see progress
2. If stuck >30 minutes, redeploy: Click **Manual Deploy** → **Deploy latest commit**

---

## Step 8: After Deployment

### Monitor Your Services
- Check **Logs** regularly for errors
- Set up email alerts in Render settings
- Monitor resource usage (CPU, memory)

### Auto-Deploy on Git Push
Render automatically redeploys when you:
1. Push to `main` branch (default)
2. Or manually trigger via **Manual Deploy**

### Update Environment Variables
1. Go to service → **Environment**
2. Edit variable → **Save**
3. Service will redeploy automatically

### Scale Services (if needed)
- Go to service **Settings**
- Upgrade **Plan** to increase resources
- Render will handle scaling seamlessly

---

## Environment Variables Reference

### Backend `.env` (for local development)
```env
NODE_ENV=development
PORT=3001
DATABASE_URL=postgresql://user:password@localhost:5432/tripease
JWT_SECRET=your-secret-key-here
JWT_REFRESH_SECRET=your-refresh-secret-here
RESEND_API_KEY=your-resend-api-key
```

### Frontend `.env` (for local development)
```env
VITE_API_URL=http://localhost:3001
```

---

## Support & Resources

- **Render Docs:** https://render.com/docs
- **Deployment Error Help:** https://render.com/docs/troubleshooting
- **Monitoring:** Render Dashboard → Logs tab
- **Support:** support@render.com

---

## Next Steps After Going Live

1. ✅ Test all user flows thoroughly
2. ✅ Set up monitoring and alerts
3. ✅ Configure custom domain (if wanted)
4. ✅ Set up SSL/HTTPS (automatic with Render)
5. ✅ Monitor database growth
6. ✅ Plan backup strategy
7. ✅ Document admin procedures for production

---

**Last Updated:** April 5, 2026
**Project:** TripEase Ghana
**Backend:** Node.js/Express on Render
**Frontend:** React/Vite on Render
**Database:** PostgreSQL on Render (or external)
