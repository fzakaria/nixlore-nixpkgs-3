From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] r-modules: regenerate CRAN, BIOC and IRKernel
Date: Tue, 24 Nov 2015 14:04:18 +0000
Message-ID: <11247.patch.7d7b15f99b51@nixpkgs.nixlore.dev>
In-Reply-To: <11247@nixpkgs.nixlore.dev>
References: <11247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11247/commits/7d7b15f99b511c78b04c72aae20037643e67b97f
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix  |  2192 +--
 pkgs/development/r-modules/cran-packages.nix  | 14993 ++++++++--------
 .../r-modules/irkernel-packages.nix           |    12 +-
 3 files changed, 8623 insertions(+), 8574 deletions(-)

[nixlore: this patch is 2622248 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/irkernel-packages.nix b/pkgs/development/r-modules/irkernel-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7d7b15f99b511c78b04c72aae20037643e67b97f.patch
