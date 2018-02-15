From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bioconductor: 3.4 -> 3.6
Date: Thu, 15 Feb 2018 23:52:56 +0000
Message-ID: <35023.patch.cfc07bcf0eee@nixpkgs.nixlore.dev>
In-Reply-To: <35023@nixpkgs.nixlore.dev>
References: <35023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35023/commits/cfc07bcf0eee0a9c767cc9157b7785a264090d86
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  451 +-
 .../r-modules/bioc-experiment-packages.nix    |  636 +--
 pkgs/development/r-modules/bioc-packages.nix  | 2773 ++++++------
 pkgs/development/r-modules/cran-packages.nix  | 3790 +++++++++--------
 pkgs/development/r-modules/default.nix        |   39 +-
 .../r-modules/generate-r-packages.R           |   10 +-
 .../r-modules/patches/BayesBridge.patch       |    9 -
 .../r-modules/patches/BayesLogit.patch        |   12 -
 8 files changed, 4046 insertions(+), 3674 deletions(-)
 delete mode 100644 pkgs/development/r-modules/patches/BayesBridge.patch
 delete mode 100644 pkgs/development/r-modules/patches/BayesLogit.patch

[nixlore: this patch is 2483857 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
diff --git a/pkgs/development/r-modules/patches/BayesBridge.patch b/pkgs/development/r-modules/patches/BayesBridge.patch
diff --git a/pkgs/development/r-modules/patches/BayesLogit.patch b/pkgs/development/r-modules/patches/BayesLogit.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/cfc07bcf0eee0a9c767cc9157b7785a264090d86.patch
