From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: Update CRAN and bioconductor packages
Date: Thu, 05 Dec 2019 02:34:41 +0000
Message-ID: <75010.patch.c572f5f1dcd4@nixpkgs.nixlore.dev>
In-Reply-To: <75010@nixpkgs.nixlore.dev>
References: <75010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75010/commits/c572f5f1dcd4bf385c809978185122802abd225e
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |    6 +-
 pkgs/development/r-modules/cran-packages.nix | 2982 ++++++++++--------
 2 files changed, 1642 insertions(+), 1346 deletions(-)

[nixlore: this patch is 1646342 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c572f5f1dcd4bf385c809978185122802abd225e.patch
