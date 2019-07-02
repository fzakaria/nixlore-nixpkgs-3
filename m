From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: Update CRAN and bioconductor packages
Date: Tue, 02 Jul 2019 20:49:34 +0000
Message-ID: <64192.patch.46bca1d64365@nixpkgs.nixlore.dev>
In-Reply-To: <64192@nixpkgs.nixlore.dev>
References: <64192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64192/commits/46bca1d6436595bfce9cced3ae3b749761ade2f9
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |   46 +-
 pkgs/development/r-modules/cran-packages.nix | 4270 ++++++++++--------
 pkgs/development/r-modules/default.nix       |    2 -
 3 files changed, 2386 insertions(+), 1932 deletions(-)

[nixlore: this patch is 2064963 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/46bca1d6436595bfce9cced3ae3b749761ade2f9.patch
