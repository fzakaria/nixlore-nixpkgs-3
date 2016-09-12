From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some icons (SVG?) are not displayed in Xfce in 16.09beta172
Date: Mon, 12 Sep 2016 12:53:25 +0000
Message-ID: <18536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18536
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I’ve tentatively updated my mother’s laptop—her DM is Xfce—to 16.09beta172 and some of the icons are gone:
- Chromium’s,
- battery applet,
- “Applications” menu in the corner of the display,
- LibreOffice.

Also, this might be of importance, `gtk-update-icon-cache` is gone from the `PATH`. It was there, previously.
### Steps to reproduce
1. Enable Xfce on 16.09beta172.
2. Install, e.g., Chromium → no icon shown in Xfce.
## Technical details
- System: 16.09beta172.e3bdf6b (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "16.09beta172.e3bdf6b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18536
