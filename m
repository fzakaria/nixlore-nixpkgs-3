From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] SELinux fixes and updates to 2012-09-24
Date: Sun, 24 Feb 2013 12:59:42 +0000
Message-ID: <336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know nothing about SElinux, so I'll keep the updates here until someone reviews and/or tests (everything build on my machine). We probably want to be careful about these packages.

I presume it's best to keep the SELinux packages in sync, so that's what the `libsepol.se_release` is supposed to do in future (and simplify updating).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/336
base-commit: 07d26cea06c6609322944b67f0a75232fc202465
