From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anders: 5.0.0 -> 5.12.1
Date: Fri, 08 May 2026 07:19:25 +0000
Message-ID: <517959.patch.4a6e6aefc301@nixpkgs.nixlore.dev>
In-Reply-To: <517959@nixpkgs.nixlore.dev>
References: <517959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517959/commits/4a6e6aefc3016acfc13524ec273fe2255ab5cef4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anders/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anders/package.nix b/pkgs/by-name/an/anders/package.nix
index 8ee83c272cf4..cf5d04bb9152 100644
--- a/pkgs/by-name/an/anders/package.nix
+++ b/pkgs/by-name/an/anders/package.nix
@@ -6,7 +6,7 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "anders";
-  version = "5.0.0";
+  version = "5.12.1";
 
   duneVersion = "3";
 
@@ -14,7 +14,7 @@ ocamlPackages.buildDunePackage rec {
     owner = "groupoid";
     repo = "anders";
     tag = version;
-    sha256 = "sha256-8T/+faVsmgghjxC4SkXQ5B6KDuhVO9NdwMvu7UDlk/0=";
+    sha256 = "sha256-LHp7ErHigoZBCO1grPuSehjzPLM0Vw1CmZcxw/thlxY=";
   };
 
   strictDeps = true;
