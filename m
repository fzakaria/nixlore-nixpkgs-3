From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Wrapped R's package system similarly to perlPackages
Date: Thu, 26 Sep 2013 21:50:09 +0000
Message-ID: <1016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1016
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The R programming language has a package system and a package repository (CRAN).  This change adds support for R packages, modelled on the perlPackages expression(s).  I have split the R package expressions off into a seperate file r-packages.nix and populated it with a few packages.  It is not complete, there are many more packages on CRAN.  It may be possible to automatically populate these expressions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1016
base-commit: 36fca9480535c08220bdd7838bbd1dbf42661d3e
