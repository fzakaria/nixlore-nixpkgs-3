From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xprite-editor: fix build by migrating off legacy fetchCargo
Date: Sun, 16 Feb 2020 00:22:13 +0000
Message-ID: <80223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80223
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently broken; see #79975 for details. Would also be fixed by #80153
eventually, but since we want to upgrade either way we might as well do so now.

https://hydra.nixos.org/job/nixpkgs/trunk/xprite-editor.x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80223
base-commit: 27006fcb4d09808c1a5fe5e1b67c8c5f31f311ca
