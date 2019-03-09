From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run can't run digikam
Date: Sat, 09 Mar 2019 16:29:44 +0000
Message-ID: <57127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57127
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to run [digikam](https://files.kde.org/digikam/digikam-6.0.0-beta3-20181228T114626-x86-64.appimage) using `appimage-run`. I noticed two things:

- `libgpgerror` was missing. Adding it to `targetPkgs` fixes that issue. Is `appimage-run` supposed to be able to run all appimages? Should we add `libgpgerror`?
- command line arguments aren't passed on to the appimage

CC @tilpner

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57127
