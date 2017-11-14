From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Semi-automated Emacs package updates
Date: Tue, 14 Nov 2017 12:56:43 +0000
Message-ID: <31659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31659
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update emacs packages.

###### Things done

Some packages hand-checked.  `emacsPackagesNg` expression (successfully) tested for evaluation with `nix-env -f. -qaA emacsPackagesNg`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31659
base-commit: d70a021b956988da63acaaba4f95d59576ab1387
