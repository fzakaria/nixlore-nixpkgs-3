From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Altcoins: Add go-ubiq
Date: Sun, 10 Dec 2017 05:34:16 +0000
Message-ID: <32532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32532
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds go-ubiq, the ubiq clone of go-ethereum, to nixpkgs.

I started by copying go-ethereum.nix from altcoins directory, but could not get it to build using buildGoPackage, so I used the standard mkDerivation instead and was able to get it to build and run successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32532
base-commit: 0964410b2893a505c88bc867b1b76e046165890c
