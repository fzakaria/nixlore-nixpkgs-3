From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some application icons missing in GNOME3 (NixOS 16.09/unstable)
Date: Wed, 06 Jul 2016 16:10:03 +0000
Message-ID: <16758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16758
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When moving a NixOS 16.03 system to 16.09/unstable, some application icons are missing in the GNOME3 UI (dash/dock/activities/overview or what's it called). One particular example is chromium. chromium is in in environment.systemPackages, so it's consistent with the rest of the system. Moving back to 16.03 makes the icons appear again.

Not all icons disappear. For instance, the GNOME "Web" application has working icons also on master.
### Steps to reproduce
- GNOME3 desktop (haven't tested other DEs)
- With chromium installed, see if it has the "chromium" icon in the gnome shell activities view. If broken, the icon is the stock "program" icon (or what's it called), which is used when no icon is available.
## Technical details
- System: NixOS 16.09/unstable @ 0d5be595a7c707be1cedebf1f14a47cafdf0a3f4 (master as of today, but the issue has been there for weeks)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16758
