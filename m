From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] R: Update CRAN and bioconductor packages
Date: Sun, 26 Apr 2020 21:22:37 +0000
Message-ID: <86081.patch.cb1a13ad9877@nixpkgs.nixlore.dev>
In-Reply-To: <86081@nixpkgs.nixlore.dev>
References: <86081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86081/commits/cb1a13ad98779cfaac8b7d25857d8945c8233c22
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |    8 +-
 pkgs/development/r-modules/cran-packages.nix | 1419 +++++++++---------
 pkgs/development/r-modules/default.nix       |    2 -
 3 files changed, 722 insertions(+), 707 deletions(-)

[nixlore: this patch is 930762 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cb1a13ad98779cfaac8b7d25857d8945c8233c22.patch
