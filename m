From: =?utf-8?q?Fernando_Paredes_Garc=C3=ADa?= <fernando@develcuy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Coding standards
Date: Wed, 28 Nov 2018 03:43:33 +0000
Message-ID: <51161.patch.1cbecb0d7ef4@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161/commits/1cbecb0d7ef45a7988bed6b857320ce8da280c9c
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/palemoon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
index 15489a6c63c0..f4927b5d1551 100644
--- a/pkgs/applications/networking/browsers/palemoon/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     name   = "palemoon-src";
     owner  = "MoonchildProductions";
     repo   = "UXP";
-    rev    = "PM" + version + "_Release";
+    rev    = "PM${version}_Release";
     sha256 = "0jcp5imiar88r72kspwjynbl0r3v90knyszagjydkrx9g58lkpzr";
   };
 
