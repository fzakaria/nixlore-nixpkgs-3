From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buildbot: 0.9.0.post1 -> 0.9.3
Date: Mon, 30 Jan 2017 17:48:15 +0000
Message-ID: <22297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22297
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes unneeded patching
- Adds worker to build inputs now needed for tests
- Replaces enableworker option with worker configuration module
- Openssh required for tests
- Fixes worker hardcoded paths
- Tested on Nixos Unstable

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22297
base-commit: 7c435a82ceed77fd6121ff6ef86e4399a748d201
