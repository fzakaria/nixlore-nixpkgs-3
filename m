From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] R: 3.2.4 -> 3.3.2
Date: Wed, 15 Feb 2017 05:44:26 +0000
Message-ID: <22817.patch.4bb87272847c@nixpkgs.nixlore.dev>
In-Reply-To: <22817@nixpkgs.nixlore.dev>
References: <22817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22817/commits/4bb87272847c9d8b8ac4397511fd091d2f273fc3
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/R/default.nix  |   12 +-
 .../science/math/R/zlib-version-check.patch   |   20 +
 .../r-modules/bioc-annotation-packages.nix    |  482 +-
 .../r-modules/bioc-experiment-packages.nix    |  552 +-
 pkgs/development/r-modules/bioc-packages.nix  | 2315 ++---
 pkgs/development/r-modules/cran-packages.nix  | 7689 +++++++++++------
 pkgs/development/r-modules/default.nix        |   12 -
 .../r-modules/generate-r-packages.R           |   10 +-
 8 files changed, 6662 insertions(+), 4430 deletions(-)
 create mode 100644 pkgs/applications/science/math/R/zlib-version-check.patch

[nixlore: this patch is 2638612 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
diff --git a/pkgs/applications/science/math/R/zlib-version-check.patch b/pkgs/applications/science/math/R/zlib-version-check.patch
diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R

The whole patch: https://github.com/NixOS/nixpkgs/commit/4bb87272847c9d8b8ac4397511fd091d2f273fc3.patch
