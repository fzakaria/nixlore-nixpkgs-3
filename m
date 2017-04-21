From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] R: update CRAN and BIOC package sets
Date: Fri, 21 Apr 2017 18:37:49 +0000
Message-ID: <25096.patch.430cbcfd2bc7@nixpkgs.nixlore.dev>
In-Reply-To: <25096@nixpkgs.nixlore.dev>
References: <25096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25096/commits/430cbcfd2bc705ecfaf59d431b1274b5e671b123
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix | 2504 +++++++++---------
 pkgs/development/r-modules/cran-packages.nix | 2372 +++++++++--------
 pkgs/development/r-modules/default.nix       |   13 -
 3 files changed, 2615 insertions(+), 2274 deletions(-)

[nixlore: this patch is 1655061 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/430cbcfd2bc705ecfaf59d431b1274b5e671b123.patch
