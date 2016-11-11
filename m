From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saxon: use sha256
Date: Fri, 11 Nov 2016 03:07:12 +0000
Message-ID: <20334.patch.7d4ffab20206@nixpkgs.nixlore.dev>
In-Reply-To: <20334@nixpkgs.nixlore.dev>
References: <20334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20334/commits/7d4ffab20206a7571a1605e3cbf142c5c1c164cd
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/java/saxon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/java/saxon/default.nix b/pkgs/development/libraries/java/saxon/default.nix
index 1677376230b4..fcd884f0a419 100644
--- a/pkgs/development/libraries/java/saxon/default.nix
+++ b/pkgs/development/libraries/java/saxon/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation {
   builder = ./unzip-builder.sh;
   src = fetchurl {
     url = mirror://sourceforge/saxon/saxon6_5_3.zip;
-    md5 = "7b8c7c187473c04d2abdb40d8ddab5c6";
+    sha256 = "0l5y3y2z4wqgh80f26dwwxwncs8v3nkz3nidv14z024lmk730vs3";
   };
 
   nativeBuildInputs = [ unzip ];
