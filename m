From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] rPackages: regenerate cran-packages.nix
Date: Sun, 13 Nov 2016 11:33:50 +0000
Message-ID: <20379.patch.a2f193b87ea8@nixpkgs.nixlore.dev>
In-Reply-To: <20379@nixpkgs.nixlore.dev>
References: <20379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20379/commits/a2f193b87ea8deff4c71b7c8bd92d3ab4f7c9225
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 8203 ++++++++++--------
 1 file changed, 4736 insertions(+), 3467 deletions(-)

[nixlore: this patch is 1968918 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a2f193b87ea8deff4c71b7c8bd92d3ab4f7c9225.patch
