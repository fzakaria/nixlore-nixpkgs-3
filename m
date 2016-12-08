From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ndiswrapper: mark as broken
Date: Thu, 08 Dec 2016 22:14:17 +0000
Message-ID: <21007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21007
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails across all our kernels.  There is a new version 1.60, but it, too, fails to build.  Until somebody comes along to patch around it, we might as well mark this as broken.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21007
base-commit: 469e5e7768cf850ac4c5a8e6df43a52f209c3b79
