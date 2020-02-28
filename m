From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: Update CRAN and bioconductor packages
Date: Fri, 28 Feb 2020 17:32:24 +0000
Message-ID: <81307.patch.f5afc20d0649@nixpkgs.nixlore.dev>
In-Reply-To: <81307@nixpkgs.nixlore.dev>
References: <81307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81307/commits/f5afc20d0649428bb99ed4a4048d38e71e380dc4
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |   28 +-
 pkgs/development/r-modules/cran-packages.nix | 5544 +++++++++---------
 pkgs/development/r-modules/default.nix       |   16 -
 3 files changed, 2870 insertions(+), 2718 deletions(-)

[nixlore: this patch is 2457463 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f5afc20d0649428bb99ed4a4048d38e71e380dc4.patch
