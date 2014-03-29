From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia-x11: Fix build with kernel 3.13.
Date: Sat, 29 Mar 2014 22:37:37 +0000
Message-ID: <2070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2070
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel 3.13 patch is failing to apply with the updated driver. Presumably it is no longer needed. Tested that it compiles (but not yet that it works).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2070
base-commit: 090ee41e6bc1a0fae5c0e85ed213e9ae97211cc3
