From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Bluez 5.8 and other packages that required upgrading
Date: Wed, 28 Aug 2013 17:21:53 +0000
Message-ID: <881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/881
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal was just a system using Bluez5, which did not work out of the box. I fixed all the dependencies, and upgraded bluez5 to 5.8.

It is also compatible with the NixOS bluetooth service, to use set a packageOverride for bluez = pkgs.bluez5;

---
GitHub: https://github.com/NixOS/nixpkgs/pull/881
base-commit: 8bcfcac0c1b203de5d3c4fd66c38e3a5d017a2a7
