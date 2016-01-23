From: "tvestelind" <tvestelind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Haka: new package
Date: Sat, 23 Jan 2016 00:26:35 +0000
Message-ID: <12560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12560
X-GitHub-Login: tvestelind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made a package for Haka, a tool for capturing and filtering TCP/IP traffic. Their repository can be found here: https://github.com/haka-security/haka/
I also added options and a systemd service for NixOS.
Most of the testing have been manual but I also added a very basic test to nixos/tests/haka.nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12560
base-commit: ecc48af0ce20e24a7e4d56e663f5752d69384644
