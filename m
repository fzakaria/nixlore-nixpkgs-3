From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "pkgs/top-level/release.nix.nix: Use fetchGit if possible"
Date: Wed, 04 Jul 2018 19:55:27 +0000
Message-ID: <43042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43042
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 67d0a57ef9eedde69192e08db77751c1c1062e0e.

which caused evaluation errors in restricted eval mode, producing:

error: access to URI
'/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-1-lassulus.ewr1.nix.ci' is
forbidden in restricted mode

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43042
base-commit: 2fa3fa023f6bbbbe6447a486e2480793ff8abecf
