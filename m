From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rPackages: regenerate cran-packages.nix
Date: Mon, 14 Nov 2016 02:56:29 +0000
Message-ID: <20400.patch.c77f3812fed8@nixpkgs.nixlore.dev>
In-Reply-To: <20400@nixpkgs.nixlore.dev>
References: <20400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20400/commits/c77f3812fed8abdca63532c34118f9bc79b8f589
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 8203 ++++++++++--------
 1 file changed, 4736 insertions(+), 3467 deletions(-)

[nixlore: this patch is 1968918 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c77f3812fed8abdca63532c34118f9bc79b8f589.patch
