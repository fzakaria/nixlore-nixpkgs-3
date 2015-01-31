From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use newer kernel headers for cross compilation.
Date: Sat, 31 Jan 2015 14:29:43 +0000
Message-ID: <6080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6080
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for ARMv7/BeagleBone since the old version does not have the `omap2plus_defconfig`.
I don't know if this breaks anything (I wouldn't worry about it considering cross compilation has been generally broken lately).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6080
base-commit: 59d1d46088e7eea23012a966acde7a055c6955d0
