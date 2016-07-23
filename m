From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix nixos-version --hash when building from git
Date: Sat, 23 Jul 2016 21:02:12 +0000
Message-ID: <17218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17218
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, when building from a git checkout of nixpkgs, `nixos-version --hash` would 
always just print out "master". Now it prints the same git commit as `nixos-version` does, which
already worked correctly before.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17218
base-commit: d21727991b7564aeab65ff8b492368164411635f
