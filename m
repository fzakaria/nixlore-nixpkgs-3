From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: 1.5.4 -> 1.5.5
Date: Wed, 16 Dec 2026 09:26:38 +0000
Message-ID: <603121.patch.e01de7c8d2c9@nixpkgs.nixlore.dev>
In-Reply-To: <603121@nixpkgs.nixlore.dev>
References: <603121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603121/commits/e01de7c8d2c962bf40efdc969d9abab276197461
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index d68075ddf549..f9e756543cbc 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -71,14 +71,14 @@ let
 in
 flutter329.buildFlutterApplication (finalAttrs: {
   pname = "rustdesk";
-  version = "1.5.4";
+  version = "1.5.5";
 
   src = fetchFromGitHub {
     owner = "rustdesk";
     repo = "rustdesk";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-S1/U2H8RSXdYafN42/8qF7QUKLyIbLqoYWZ8c0InrN4=";
+    hash = "sha256-B/sdmBqUIIAGLlZnMAp1RsktebXVLO8JcA6F9wjwgqQ=";
   };
 
   env.VCPKG_ROOT = "/homeless-shelter"; # idk man, makes the build go since https://github.com/21pages/hwcodec/commit/1873c34e3da070a462540f61c0b782b7ab15dc84
@@ -106,7 +106,7 @@ flutter329.buildFlutterApplication (finalAttrs: {
       src
       patches
       ;
-    hash = "sha256-HU873gn0Yw3ADQjWyqiK8yemct/GBIA4ii70390CJjI=";
+    hash = "sha256-RyMqyp5PvXKJgiJIVEC8ebSwX5ijmEaj6l4/E/e4GuU=";
   };
 
   dontCargoBuild = true;
