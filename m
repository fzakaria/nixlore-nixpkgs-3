From: "Ben" <benbals+accounts@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update GeoGebra
Date: Fri, 26 Apr 2019 16:03:39 +0000
Message-ID: <60272.patch.20dfd9de3fa7@nixpkgs.nixlore.dev>
In-Reply-To: <60272@nixpkgs.nixlore.dev>
References: <60272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60272/commits/20dfd9de3fa777fc3cb13bb895979f7026f18533
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/geogebra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
index 755a60940388..71af752e61df 100644
--- a/pkgs/applications/science/math/geogebra/default.nix
+++ b/pkgs/applications/science/math/geogebra/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   name = "geogebra-${version}";
-  version = "5-0-472-0";
+  version = "5-0-535-0";
 
   preferLocalBuild = true;
 
