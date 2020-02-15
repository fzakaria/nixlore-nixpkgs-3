From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pijul: fix build by migrating off legacy fetchCargo
Date: Sat, 15 Feb 2020 23:42:00 +0000
Message-ID: <80216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80216
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently broken; see #79975 for details. Would also be fixed by #80153
eventually, but since we want to upgrade either way we might as well do so now.

https://hydra.nixos.org/job/nixpkgs/trunk/pijul.x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80216
base-commit: 6b08d7fd894a06ee5e933caec385d933cb3f988e
