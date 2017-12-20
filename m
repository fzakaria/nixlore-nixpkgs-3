From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Drop outdated Haskell package sets
Date: Wed, 20 Dec 2017 12:39:37 +0000
Message-ID: <32891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32891
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop package sets for GHC 6.12.x, 7.0.x, 7.2.x, 7.4.x, and 7.6.x. These old package sets have been broken and unmaintained for a long time now. We keep the compilers around for the time being.
 
Also drop obsolete GHC version 7.10.2; we have 7.10.3.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32891
base-commit: 867b0fddb08feb1975a0da0fd67128299fc3d26f
