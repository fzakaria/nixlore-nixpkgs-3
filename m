From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: unbreak hnix build
Date: Wed, 14 Aug 2019 23:37:32 +0000
Message-ID: <66655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66655
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build of hnix (See #66623). Tested that it works well for my Firefox addon package set generator.

Note, I've never attempted to work with hackage2nix before so please check if I did anything silly.

cc @Infinisil, @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66655
base-commit: dc525e8b1298b8d6ded225ffa8254c3f6ca5bed6
