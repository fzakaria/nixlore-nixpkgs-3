From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/acme: fix on i686, improve timing
Date: Sat, 12 May 2018 23:35:42 +0000
Message-ID: <40410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40410
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Test failed consistently for i686.
Fix it and improve timing to prevent non-deterministic failures under high load on Hydra.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40410
base-commit: 78fba374c47f487824dbd4c75ba7f0366f61608c
