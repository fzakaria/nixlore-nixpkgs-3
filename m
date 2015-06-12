From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] R: regenerate CRAN packages
Date: Fri, 12 Jun 2015 00:46:27 +0000
Message-ID: <8298.patch.29779ae6425e@nixpkgs.nixlore.dev>
In-Reply-To: <8298@nixpkgs.nixlore.dev>
References: <8298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8298/commits/29779ae6425e2e6d5f4cbe0671243b6b85e853b4
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 1035 ++++++++++--------
 1 file changed, 583 insertions(+), 452 deletions(-)

[nixlore: this patch is 560857 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/29779ae6425e2e6d5f4cbe0671243b6b85e853b4.patch
