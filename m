From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librist: 0.2.20 -> 0.2.21
Date: Wed, 30 Dec 2026 13:03:20 +0000
Message-ID: <609418.patch.ae55cfddd563@nixpkgs.nixlore.dev>
In-Reply-To: <609418@nixpkgs.nixlore.dev>
References: <609418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609418/commits/ae55cfddd563c76c0e9f95e5d814ed562bc61bf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index c658be04d1b1..57f69b4c88cf 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "librist";
-  version = "0.2.20";
+  version = "0.2.21";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rist";
     repo = "librist";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TaO1vQsJ/sJ/YFW7Ykv9HywsrtEy/3R4+BfxS1v/ZBY=";
+    hash = "sha256-5NQRa5HoetmEp95E8816HXeqeAZmqzgKx//TyodbKIg=";
   };
 
   outputs = [
