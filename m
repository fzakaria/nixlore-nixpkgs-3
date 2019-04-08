From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: update CRAN and Bioconductor package sets
Date: Mon, 08 Apr 2019 19:15:37 +0000
Message-ID: <59186.patch.ec4f7f2504e1@nixpkgs.nixlore.dev>
In-Reply-To: <59186@nixpkgs.nixlore.dev>
References: <59186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59186/commits/ec4f7f2504e12a1ea00e1edaa79e65ef4e1424f7
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |  108 +-
 pkgs/development/r-modules/cran-packages.nix | 1875 ++++++++++--------
 pkgs/development/r-modules/default.nix       |    2 -
 3 files changed, 1081 insertions(+), 904 deletions(-)

[nixlore: this patch is 1173415 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ec4f7f2504e12a1ea00e1edaa79e65ef4e1424f7.patch
