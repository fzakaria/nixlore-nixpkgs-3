From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update CRAN and Bioconductor package sets
Date: Mon, 11 Mar 2019 17:49:51 +0000
Message-ID: <57423.patch.ed566a1ef2c0@nixpkgs.nixlore.dev>
In-Reply-To: <57423@nixpkgs.nixlore.dev>
References: <57423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57423/commits/ed566a1ef2c094d7e4da8bac2222a8b0feff8014
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |  166 +-
 pkgs/development/r-modules/cran-packages.nix | 1921 ++++++++++--------
 pkgs/development/r-modules/default.nix       |    1 -
 3 files changed, 1125 insertions(+), 963 deletions(-)

[nixlore: this patch is 1267543 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ed566a1ef2c094d7e4da8bac2222a8b0feff8014.patch
