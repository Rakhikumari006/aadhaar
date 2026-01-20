# 🚀 Quick Deploy to Vercel

## Option 1: One-Click Deploy (Fastest)

1. **Push to GitHub:**

   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
   git push -u origin main
   ```

2. **Deploy on Vercel:**
   - Visit: https://vercel.com/new
   - Click "Import Project"
   - Select your GitHub repository
   - Click "Deploy" (Vercel auto-detects configuration)

3. **Done!** Your app will be live at `https://your-project.vercel.app`

## Option 2: Using Vercel CLI

```bash
# Install Vercel CLI globally
npm install -g vercel

# Navigate to project
cd c:\Users\kumar\OneDrive\Desktop\UIDI-Project

# Login to Vercel
vercel login

# Deploy
vercel

# Deploy to production
vercel --prod
```

## What Happens During Deployment

1. ✅ Frontend builds with Vite (React + TypeScript)
2. ✅ Backend deploys as serverless Python functions
3. ✅ API routes automatically configured at `/api/*`
4. ✅ CORS enabled for cross-origin requests
5. ✅ SSL certificate automatically provisioned
6. ✅ CDN distribution enabled globally

## Test Your Deployment

Visit these endpoints after deployment:

- **Frontend**: `https://your-app.vercel.app`
- **API Health**: `https://your-app.vercel.app/api/health`
- **Upload Status**: `https://your-app.vercel.app/api/datasets/status`

## Features That Work on Vercel

✅ File upload (biometric, enrollment, demographic datasets)
✅ Dataset consolidation
✅ Real-time charts and visualizations
✅ Map visualization
✅ ML insights and analysis
✅ Data filtering
✅ Export to CSV/Excel

## Environment Variables

Already configured in `.env.production`:

- `VITE_API_BASE_URL=/api` (uses relative path for production)

## Troubleshooting

**Issue**: API not working
**Fix**: Check `/api/health` endpoint. If 404, verify vercel.json routing.

**Issue**: Upload fails
**Fix**: Vercel has 50MB request limit. Split large files or upgrade plan.

**Issue**: Timeout on ML analysis
**Fix**: Vercel free tier has 10s timeout. Optimize code or upgrade plan.

## Need Help?

📖 Full guide: See [VERCEL_DEPLOYMENT.md](./VERCEL_DEPLOYMENT.md)
🌐 Vercel Docs: https://vercel.com/docs
💬 Support: https://vercel.com/support

---

**Your project is 100% ready for Vercel deployment!** Just follow Option 1 or 2 above.
