From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: regenerate CRAN packages
Date: Tue, 17 Nov 2015 13:36:28 +0000
Message-ID: <11093.patch.cab1f3de5efd@nixpkgs.nixlore.dev>
In-Reply-To: <11093@nixpkgs.nixlore.dev>
References: <11093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11093/commits/cab1f3de5efdac57d3da6ed4ec5a98688b779257
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 1646 ++++++++++--------
 pkgs/development/r-modules/default.nix       |    6 -
 2 files changed, 950 insertions(+), 702 deletions(-)

[nixlore: this patch is 808727 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cab1f3de5efdac57d3da6ed4ec5a98688b779257.patch
