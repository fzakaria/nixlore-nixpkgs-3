From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gomuks-web: 26.11.1 -> 26.12
Date: Wed, 16 Dec 2026 22:56:13 +0000
Message-ID: <603442.patch.3085b0d583ed@nixpkgs.nixlore.dev>
In-Reply-To: <603442@nixpkgs.nixlore.dev>
References: <603442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603442/commits/3085b0d583ed204c049ceac2a67ec48e7c4d9bf3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gomuks/gomuks/releases/tag/v0.2612.0
(cherry picked from commit 273883d647d8cb7ea4033de1843c767cfc606bde)
---
 pkgs/by-name/go/gomuks-web/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
index 0532ca06f9fa..b10972f69919 100644
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ b/pkgs/by-name/go/gomuks-web/package.nix
@@ -11,18 +11,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomuks-web";
-  version = "26.11.1";
-  tag = "v0.2611.1";
+  version = "26.12";
+  tag = "v0.2612.0";
 
   src = fetchFromGitHub {
     owner = "gomuks";
     repo = "gomuks";
     inherit (finalAttrs) tag;
-    hash = "sha256-ZW8syNxvEx02ytoWJWVu4jfLzGjUaUE98CKW40+EvUc=";
+    hash = "sha256-c9Dq7+tGvsf5Fg23YpB0OS1GllclfsOmKF1ccvW1fFc=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-ymC5YmC8eNlorZ1AWfduMG/gcU21KiesNP0JNEKtAbA=";
+  vendorHash = "sha256-838ZwBCkSG5h/oN/2FQ0zc7tAhkaufjkvVAZoIBeZNQ=";
 
   nativeBuildInputs = [
     nodejs
@@ -38,7 +38,7 @@ buildGoModule (finalAttrs: {
     npmRoot = "web";
     npmDeps = fetchNpmDeps {
       src = "${finalAttrs.src}/web";
-      hash = "sha256-gwkb3tGhmcbfclJMIO8rTOexzFfUFOmYE93vdgwUK/Y=";
+      hash = "sha256-5Es2Eq0xfzoB9RzGqn3xdlX2xeo+OjpGl3wDeXqrBlc=";
     };
   };
 
