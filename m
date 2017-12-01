From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/42] R: update package set
Date: Fri, 01 Dec 2017 20:59:40 +0000
Message-ID: <32241.patch.65b15c40f1ff@nixpkgs.nixlore.dev>
In-Reply-To: <32241@nixpkgs.nixlore.dev>
References: <32241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32241/commits/65b15c40f1ff271b64aafda29e2a93bade5e5f9b
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 2922 ++++++++++--------
 pkgs/development/r-modules/default.nix       |    1 -
 2 files changed, 1674 insertions(+), 1249 deletions(-)

[nixlore: this patch is 1425049 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/65b15c40f1ff271b64aafda29e2a93bade5e5f9b.patch
