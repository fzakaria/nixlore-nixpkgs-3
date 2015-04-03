From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use libvpx-git on Darwin
Date: Fri, 03 Apr 2015 17:29:23 +0000
Message-ID: <7156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7156
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libvpx 1.3.0 is extremely challenging for us to compile on Darwin. I
think we would need to use clang 3.5 and patch the configure scripts
heavily. But libvpx-git works great, so lets just use that instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7156
base-commit: 6d4a9fa393bfc8d5aaf4fda85ddb9a531104c4cf
