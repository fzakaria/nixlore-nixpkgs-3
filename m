From: "Jeffrey David Johnson" <jefdaj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] r-modules: update CRAN, add Bioconductor data pkgs
Date: Wed, 23 Mar 2016 06:11:54 +0000
Message-ID: <14144.patch.66bcbfb93df1@nixpkgs.nixlore.dev>
In-Reply-To: <14144@nixpkgs.nixlore.dev>
References: <14144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14144/commits/66bcbfb93df1a8950a548dfa83eaf16fb729efbb
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  904 ++++++
 .../r-modules/bioc-experiment-packages.nix    |  266 ++
 pkgs/development/r-modules/bioc-packages.nix  |  582 ++--
 pkgs/development/r-modules/cran-packages.nix  | 2837 +++++++++--------
 pkgs/development/r-modules/default.nix        |   21 +-
 .../r-modules/generate-r-packages.R           |   48 +-
 6 files changed, 3098 insertions(+), 1560 deletions(-)
 create mode 100644 pkgs/development/r-modules/bioc-annotation-packages.nix
 create mode 100644 pkgs/development/r-modules/bioc-experiment-packages.nix

[nixlore: this patch is 1614900 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R

The whole patch: https://github.com/NixOS/nixpkgs/commit/66bcbfb93df1a8950a548dfa83eaf16fb729efbb.patch
