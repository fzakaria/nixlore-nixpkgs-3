From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gophie: 2.3.3 -> 2.5.0
Date: Fri, 01 Jan 2027 00:01:12 +0000
Message-ID: <609984.patch.e14251087c60@nixpkgs.nixlore.dev>
In-Reply-To: <609984@nixpkgs.nixlore.dev>
References: <609984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609984/commits/e14251087c60117bc086ccc8b17010038a518ef7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gophie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gophie/package.nix b/pkgs/by-name/go/gophie/package.nix
index 988183c82ad0..8a8a4a3eb3d8 100644
--- a/pkgs/by-name/go/gophie/package.nix
+++ b/pkgs/by-name/go/gophie/package.nix
@@ -21,7 +21,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gophie";
-  version = "2.3.3";
+  version = "2.5.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jankammerath";
     repo = "gophie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h5L57lYWPIbY/Kwk//JBqZunMvU2ZsTopQhDB7Fytx0=";
+    hash = "sha256-vnv1vu09zHIJYSK1Tcs33fp14+KysLqDJsZOjg/4oew=";
   };
 
   cargoHash = "sha256-bGHXGjFWiGOYV/9VyTEv4bYgukW7VRIuKEZTTR6+PqY=";
