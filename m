From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc_multi: move glibc_multi script out of all-packages.nix
Date: Thu, 10 Jul 2014 08:09:24 +0000
Message-ID: <3225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3225
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch moves the glibc_multi build script out of all-packages.nix into a new package. I haven't touched the script itself--so this won't trigger any rebuilds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3225
base-commit: 0114a972c7411edb90af2ecc7a240386ca6834a6
