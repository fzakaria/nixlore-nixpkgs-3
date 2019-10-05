From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: Update CRAN and bioconductor packages
Date: Sat, 05 Oct 2019 12:46:37 +0000
Message-ID: <70460.patch.1b1f3b603b1c@nixpkgs.nixlore.dev>
In-Reply-To: <70460@nixpkgs.nixlore.dev>
References: <70460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70460/commits/1b1f3b603b1c9ab9a4dba68690f95db39920ce71
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 2773 ++++++++++--------
 pkgs/development/r-modules/default.nix       |    2 -
 2 files changed, 1538 insertions(+), 1237 deletions(-)

[nixlore: this patch is 1529854 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1b1f3b603b1c9ab9a4dba68690f95db39920ce71.patch
