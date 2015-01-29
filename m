From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [WIP] Some work on getting the ARM bootstrap tools working.
Date: Thu, 29 Jan 2015 01:50:52 +0000
Message-ID: <6042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6042
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt to fix the currently broken cross-compilation of ARM bootstrap tools.

The following fixes are needed before this will compile:
https://github.com/NixOS/nixpkgs/pull/6041
https://github.com/NixOS/nixpkgs/pull/6040
https://github.com/NixOS/nixpkgs/pull/6035
https://github.com/NixOS/nixpkgs/pull/5991
https://github.com/ambrop72/nixpkgs/commit/132f49f417c2f2dfe62fc7f576c18d6896cf064b (see https://github.com/NixOS/nixpkgs/issues/5949 )
https://github.com/NixOS/nixpkgs/pull/6070
https://github.com/ambrop72/nixpkgs/commit/9c337baa75d10413d652da666c855e5ddbfb03ed (see https://github.com/NixOS/nixpkgs/issues/5944 )

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6042
base-commit: b35e0a09a89ff6ccd99a9c0acef14d9b8b7a9fd0
