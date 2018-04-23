From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] R: update CRAN and BIOC package sets
Date: Mon, 23 Apr 2018 19:45:46 +0000
Message-ID: <39382.patch.94295e3cee96@nixpkgs.nixlore.dev>
In-Reply-To: <39382@nixpkgs.nixlore.dev>
References: <39382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39382/commits/94295e3cee960f54789353cb41cbc00c5ced3afc
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-experiment-packages.nix    |    6 +-
 pkgs/development/r-modules/bioc-packages.nix  |  108 +-
 pkgs/development/r-modules/cran-packages.nix  | 2314 +++++++++--------
 pkgs/development/r-modules/default.nix        |    2 -
 4 files changed, 1335 insertions(+), 1095 deletions(-)

[nixlore: this patch is 1337541 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/94295e3cee960f54789353cb41cbc00c5ced3afc.patch
