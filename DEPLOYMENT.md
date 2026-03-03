# OpenClaw Playbook Landing Page

**Live URL:** https://intermediate-hints-raid-pipe.trycloudflare.com

**Local Path:** /Users/e3n/.openclaw/workspace/BUSINESS_INFO_PRODUCT/landing-page/

**Features:**
- Dark theme with PolyDev aesthetics
- Gradient backgrounds and ambient glow
- Code window with language tabs
- Responsive design
- 50+ automation recipes / 10 templates
- $15 pricing

**To Deploy:**
```bash
cd /Users/e3n/.openclaw/workspace/BUSINESS_INFO_PRODUCT/landing-page
python3 -m http.server 8888 &
cloudflared tunnel --url http://localhost:8888
```

**Last Updated:** March 2, 2026