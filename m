From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: Update CRAN and bioconductor packages
Date: Fri, 24 Jan 2020 02:29:10 +0000
Message-ID: <78400.patch.e206c3755032@nixpkgs.nixlore.dev>
In-Reply-To: <78400@nixpkgs.nixlore.dev>
References: <78400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78400/commits/e206c375503266e23ff66b9dc078cd499b2edc53
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |   14 +-
 pkgs/development/r-modules/cran-packages.nix | 3468 +++++++++---------
 pkgs/development/r-modules/default.nix       |   23 -
 3 files changed, 1760 insertions(+), 1745 deletions(-)

[nixlore: this patch is 1832790 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e206c375503266e23ff66b9dc078cd499b2edc53.patch
