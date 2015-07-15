From: "tdimiduk" <tdimiduk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update stripe-haskell to a working version
Date: Wed, 15 Jul 2015 12:21:33 +0000
Message-ID: <8838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8838
X-GitHub-Login: tdimiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.4 had broken tests which were stopping it from installing. I contacted the authors and got them to push a version 1.4.1 to hackage which installs correctly with nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8838
base-commit: 723ab4b1374a7d850c46893a98866a210841ca4b
