From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk: 1.5.3 -> 1.5.5
Date: Mon, 14 Dec 2026 08:02:56 +0000
Message-ID: <602233.patch.9b20043116b2@nixpkgs.nixlore.dev>
In-Reply-To: <602233@nixpkgs.nixlore.dev>
References: <602233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602233/commits/9b20043116b21763ec2fbba4bc796cf06b16c029
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index b5b35d461c29..880f0cda36b7 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -38,7 +38,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustdesk";
-  version = "1.5.3";
+  version = "1.5.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -46,10 +46,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "rustdesk";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-XeVg8dIIabvQddRxU2Doqj+vQCJTXHwYSHL8G5UlAWc=";
+    hash = "sha256-B/sdmBqUIIAGLlZnMAp1RsktebXVLO8JcA6F9wjwgqQ=";
   };
 
-  cargoHash = "sha256-uFndXuBDn5u7FI/JWeYWam/aiDi4twWeOLwXNvo2HZs=";
+  cargoHash = "sha256-RyMqyp5PvXKJgiJIVEC8ebSwX5ijmEaj6l4/E/e4GuU=";
 
   patches = [
     ./make-build-reproducible.patch
