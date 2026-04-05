# Render Deployment Checklist

## Pre-Deployment (Local)

- [ ] All code committed to GitHub
- [ ] `.env` files NOT committed (.gitignore verified)
- [ ] Backend tests pass: `npm test`
- [ ] No console errors in frontend build: `npm run build`
- [ ] Database migrations created: `npm run migrate`
- [ ] Seed data ready (optional)

## Render Setup

### Backend Service
- [ ] Created service named `tripease-api`
- [ ] Build Command: `cd backend && npm install`
- [ ] Start Command: `cd backend && node src/server.js`
- [ ] Environment Variables Set:
  - [ ] `NODE_ENV` = `production`
  - [ ] `PORT` = `3001`
  - [ ] `DATABASE_URL` = PostgreSQL connection string
  - [ ] `JWT_SECRET` = Generated random string
  - [ ] `JWT_REFRESH_SECRET` = Generated random string
  - [ ] `RESEND_API_KEY` = Email service key
  - [ ] Any other required vars
- [ ] PostgreSQL service created and linked
- [ ] Backend deployed successfully (shows "Live")
- [ ] Backend URL noted: `https://tripease-api.onrender.com`

### Frontend Service
- [ ] Created service named `tripease-web`
- [ ] Build Command: `npm install && npm run build`
- [ ] Start Command: `npm run preview`
- [ ] Environment Variables Set:
  - [ ] `NODE_ENV` = `production`
  - [ ] `VITE_API_URL` = `https://tripease-api.onrender.com` (use actual URL)
- [ ] Frontend deployed successfully (shows "Live")
- [ ] Frontend URL noted: `https://tripease-web.onrender.com`

## Post-Deployment Testing

### API Health Check
- [ ] Backend health endpoint responds: `https://tripease-api.onrender.com/api/health`
- [ ] Check shows `{"status":"ok"}`

### Frontend Load
- [ ] Frontend loads at: `https://tripease-web.onrender.com`
- [ ] No console JavaScript errors
- [ ] No persistent Network tab 404 errors

### User Flows
- [ ] Register new user
  - [ ] Email sent (or mock mode)
  - [ ] User created in database
  - [ ] Redirects to login
- [ ] Login
  - [ ] Credentials work
  - [ ] JWT token received
  - [ ] Redirects to dashboard
- [ ] View Dashboard
  - [ ] User profile displays
  - [ ] All user data loads
- [ ] Create Booking
  - [ ] Can select service
  - [ ] Booking appears in user bookings
  - [ ] Receipt generated
- [ ] View Receipt
  - [ ] Receipt displays correctly
  - [ ] Download button works
  - [ ] Print button works
- [ ] Admin Panel (if applicable)
  - [ ] Admin login works
  - [ ] Admin dashboard displays
  - [ ] Admin endpoints respond

### Database
- [ ] Database connected successfully
- [ ] Tables created
- [ ] Data persists across deployments
- [ ] Backups configured (if using Render DB)

## Monitoring Setup

- [ ] Render alerts configured
- [ ] Log monitoring enabled
- [ ] Database resource monitoring active
- [ ] Email notifications for errors

## Performance Checks

- [ ] Frontend load time < 5 seconds
- [ ] API responses < 1 second
- [ ] No memory leaks observed
- [ ] Error rates near 0%

## Security

- [ ] HTTPS enabled (automatic with Render)
- [ ] CORS properly configured
- [ ] Sensitive env vars are marked "Shared"
- [ ] Database password is strong
- [ ] JWT secrets are random/strong

## Documentation

- [ ] Deployment guide saved
- [ ] Environment variables documented
- [ ] Emergency procedures documented
- [ ] Rollback procedure understood

## Go-Live Sign-Off

- [ ] Project Manager approved
- [ ] All tests passed
- [ ] Team trained on monitoring
- [ ] Support contact info shared
- [ ] Deployment date/time logged

---

## Quick Reference

**Backend Service URL:** `https://tripease-api.onrender.com`
**Frontend Service URL:** `https://tripease-web.onrender.com`
**Database:** PostgreSQL on Render

**Regular Maintenance:**
- Weekly: Check logs for errors
- Monthly: Review database size
- Quarterly: Review and update dependencies

**Emergency Contact:**
- Render Support: support@render.com
- Backend Logs: Render Dashboard → tripease-api → Logs
- Frontend Logs: Render Dashboard → tripease-web → Logs

---

**Deployment Date:** _______________
**Deployed By:** _______________
**Notes:** _______________________________________________________________________

