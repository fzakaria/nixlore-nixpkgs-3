From: "Ben Darwin" <ben@ramanujan>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove omake_rc1 from all-packages.nix since it doesn't build
Date: Sat, 01 Dec 2018 21:22:38 +0000
Message-ID: <51345.patch.0331d632b418@nixpkgs.nixlore.dev>
In-Reply-To: <51345@nixpkgs.nixlore.dev>
References: <51345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51345/commits/0331d632b418932865a0006616ac8883450d39cf
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dad30ec4b887..12e2b8854b92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8785,8 +8785,6 @@ with pkgs;
 
   omake = callPackage ../development/tools/ocaml/omake { };
 
-  inherit (ocamlPackages) omake_rc1;
-
   omniorb = callPackage ../development/tools/omniorb { };
 
   opengrok = callPackage ../development/tools/misc/opengrok { };
