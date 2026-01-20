# Deploying to Vercel - Complete Guide

This guide will help you deploy the Aadhaar Data Analytics Dashboard to Vercel with both frontend and backend working.

## Prerequisites

1. **Vercel Account**: Sign up at [vercel.com](https://vercel.com)
2. **Git Repository**: Your code should be in a Git repository (GitHub, GitLab, or Bitbucket)
3. **Vercel CLI** (optional): Install with `npm i -g vercel`

## Project Structure for Deployment

```
UIDI-Project/
├── frontend/              # React + Vite frontend
│   ├── src/
│   ├── package.json
│   ├── vite.config.ts
│   ├── .env.production   # Production environment variables
│   └── .env.development  # Development environment variables
├── backend/              # Flask Python backend
│   ├── api/
│   │   └── index.py     # Vercel serverless entry point
│   ├── app.py           # Main Flask application
│   ├── requirements.txt # Python dependencies
│   └── ...
├── vercel.json          # Vercel configuration
└── .vercelignore        # Files to ignore during deployment
```

## Step-by-Step Deployment

### Method 1: Deploy via Vercel Dashboard (Recommended)

1. **Push your code to GitHub/GitLab/Bitbucket**

   ```bash
   git init
   git add .
   git commit -m "Prepare for Vercel deployment"
   git remote add origin <your-repo-url>
   git push -u origin main
   ```

2. **Import Project to Vercel**
   - Go to [vercel.com/new](https://vercel.com/new)
   - Click "Import Project"
   - Select your Git repository
   - Click "Import"

3. **Configure Project Settings**
   - **Framework Preset**: Vite
   - **Root Directory**: Leave as is (auto-detected)
   - **Build Command**: `cd frontend && npm install && npm run build`
   - **Output Directory**: `frontend/dist`
   - **Install Command**: `npm install`

4. **Set Environment Variables** (if needed)
   - Click "Environment Variables"
   - Add any required variables
   - Click "Add"

5. **Deploy**
   - Click "Deploy"
   - Wait for the build to complete
   - Your app will be live at `https://your-project.vercel.app`

### Method 2: Deploy via Vercel CLI

1. **Install Vercel CLI**

   ```bash
   npm i -g vercel
   ```

2. **Login to Vercel**

   ```bash
   vercel login
   ```

3. **Deploy from Project Root**

   ```bash
   cd c:\Users\kumar\OneDrive\Desktop\UIDI-Project
   vercel
   ```

4. **Follow the prompts:**
   - Set up and deploy: Y
   - Which scope: Select your account
   - Link to existing project: N
   - Project name: (press enter or provide name)
   - In which directory is your code located: ./
   - Deploy: Y

5. **Production Deployment**
   ```bash
   vercel --prod
   ```

## Configuration Files Explained

### 1. `vercel.json` - Vercel Configuration

```json
{
  "version": 2,
  "builds": [
    {
      "src": "frontend/package.json",
      "use": "@vercel/static-build",
      "config": { "distDir": "frontend/dist" }
    },
    {
      "src": "backend/app.py",
      "use": "@vercel/python"
    }
  ],
  "routes": [
    {
      "src": "/api/(.*)",
      "dest": "backend/app.py"
    },
    {
      "src": "/(.*)",
      "dest": "frontend/dist/$1"
    }
  ]
}
```

**What it does:**

- Builds frontend as static site using Vite
- Deploys backend as serverless Python functions
- Routes `/api/*` to backend
- Routes everything else to frontend

### 2. `frontend/.env.production` - Production Environment

```
VITE_API_BASE_URL=/api
```

- Uses relative `/api` path for production
- Vercel routing handles forwarding to serverless backend

### 3. `frontend/.env.development` - Development Environment

```
VITE_API_BASE_URL=http://localhost:5000/api
```

- Points to local Flask server for development

### 4. `backend/api/index.py` - Serverless Entry Point

```python
from app import app
handler = app
```

- Wraps Flask app for Vercel's serverless environment

## Important Changes Made for Deployment

### Backend Changes:

1. **CORS Configuration**: Updated to allow all origins in production
2. **File Storage**: Changed from `uploads/` to `/tmp/uploads` (serverless requirement)
3. **Output Directory**: Changed from `output/` to `/tmp/output`

### Frontend Changes:

1. **API Base URL**: Now uses environment variable `VITE_API_BASE_URL`
2. **Build Configuration**: Optimized for production with code splitting
3. **Environment Files**: Separate configs for dev and production

## Testing Your Deployment

### 1. Test Locally Before Deploying

```bash
# Build frontend
cd frontend
npm install
npm run build

# Test with vercel dev (simulates serverless environment)
cd ..
vercel dev
```

### 2. After Deployment - Test These Features:

✅ **Frontend loads**: Visit your Vercel URL
✅ **API health check**: Visit `https://your-app.vercel.app/api/health`
✅ **File upload**: Upload biometric, enrollment, demographic datasets
✅ **Consolidation**: Consolidate all datasets
✅ **Charts**: Verify charts render correctly
✅ **Map**: Check map visualization
✅ **Export**: Test CSV/Excel export functionality
✅ **ML Analysis**: Run ML insights

## Troubleshooting

### Issue: "API endpoint not found"

**Solution**: Check vercel.json routes configuration. API routes must start with `/api/`

### Issue: "File upload fails"

**Solution**: Vercel serverless functions have a 50MB request limit. For larger files, consider:

- Using streaming uploads
- Deploying backend separately on a platform with higher limits

### Issue: "Backend timeouts"

**Solution**: Vercel serverless functions have execution time limits:

- Hobby plan: 10 seconds
- Pro plan: 60 seconds
- Enterprise: 900 seconds

For long-running operations (ML analysis), consider:

- Optimizing code
- Using background jobs
- Upgrading Vercel plan

### Issue: "Module not found in Python"

**Solution**: Ensure all dependencies are in `backend/requirements.txt`

### Issue: "Build fails"

**Solution**:

- Check build logs in Vercel dashboard
- Ensure Node.js and Python versions are compatible
- Verify all dependencies are properly listed

## Environment-Specific Behavior

### Development (Local)

- Frontend: `http://localhost:3000`
- Backend: `http://localhost:5000`
- API calls: Full URL with port

### Production (Vercel)

- Frontend: `https://your-app.vercel.app`
- Backend: Serverless functions at `/api/*`
- API calls: Relative path `/api/*`

## Custom Domain (Optional)

1. Go to Vercel Dashboard → Your Project → Settings → Domains
2. Add your custom domain
3. Configure DNS settings as instructed
4. SSL certificate is automatically provisioned

## Continuous Deployment

Vercel automatically deploys when you push to your repository:

- **Main/Master branch**: Production deployment
- **Other branches**: Preview deployments
- **Pull Requests**: Automatic preview URLs

## Performance Optimization

Your deployment includes:

- ✅ Code splitting for faster loads
- ✅ Automatic CDN distribution
- ✅ Gzip compression
- ✅ HTTP/2 support
- ✅ Automatic HTTPS
- ✅ Edge network caching

## Monitoring and Logs

View logs in Vercel Dashboard:

1. Go to your project
2. Click "Deployments"
3. Click on a deployment
4. View "Functions" tab for backend logs
5. View "Build" tab for build logs

## Limitations to be Aware Of

### Vercel Free (Hobby) Plan:

- 10 second serverless function timeout
- 100GB bandwidth/month
- 6,000 minutes build time/month
- 50MB request body size limit

### Solutions for Limitations:

1. **Large file uploads**: Implement chunked uploads or use external storage (S3, etc.)
2. **Long operations**: Optimize ML algorithms or use background jobs
3. **High traffic**: Upgrade to Pro plan or deploy backend separately

## Alternative Backend Deployment

If Vercel limits are restrictive, deploy backend separately:

### Option 1: Railway

```bash
# Install Railway CLI
npm i -g @railway/cli

# Login and deploy
railway login
railway init
railway up
```

### Option 2: Render

1. Create new Web Service on Render
2. Connect your repository
3. Set build command: `pip install -r backend/requirements.txt`
4. Set start command: `cd backend && python app.py`

Then update `frontend/.env.production`:

```
VITE_API_BASE_URL=https://your-backend.railway.app/api
```

## Next Steps After Deployment

1. ✅ Test all features thoroughly
2. ✅ Set up monitoring (use Vercel Analytics)
3. ✅ Configure custom domain (optional)
4. ✅ Set up error tracking (Sentry, etc.)
5. ✅ Enable HTTPS redirects (automatic on Vercel)
6. ✅ Review and optimize performance
7. ✅ Set up CI/CD workflows

## Support and Resources

- **Vercel Documentation**: https://vercel.com/docs
- **Vercel Support**: https://vercel.com/support
- **Community Discord**: https://vercel.com/discord
- **Status Page**: https://vercel-status.com

## Quick Commands Reference

```bash
# Deploy to preview
vercel

# Deploy to production
vercel --prod

# View deployment logs
vercel logs <deployment-url>

# List deployments
vercel ls

# Remove deployment
vercel rm <deployment-name>

# Open project in browser
vercel open

# Pull environment variables
vercel env pull

# Check Vercel CLI version
vercel --version
```

---

## Your Project is Now Ready for Deployment! 🚀

All configuration files have been created and your code has been updated for Vercel compatibility. Follow the steps above to deploy your application.
