From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python package hook to add /include/pythonx.x/ in NIX_CFLAGS_COMPILE
Date: Mon, 19 Jun 2017 19:17:53 +0000
Message-ID: <26719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26719
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`gcc` cannot find `pyconfig.h` even if `pkgs.python` is a `buildInput`.

### Steps to reproduce
Try to compile a code that includes `pyconfig.h`.

## Technical details
Would it be pertinent to automatically add this path into `NIX_CFLAGS_COMPILE`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26719
