From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-matter-hub: 2.0.60 -> 2.1.1
Date: Fri, 27 Nov 2026 08:33:38 +0000
Message-ID: <594017.patch.ef41d10daffa@nixpkgs.nixlore.dev>
In-Reply-To: <594017@nixpkgs.nixlore.dev>
References: <594017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594017/commits/ef41d10daffa394a969ee5efb3d6af3d1ac86d9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/home-assistant-matter-hub/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
index 36ea89c0faeb..a8c676f44b3b 100644
--- a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
+++ b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "home-assistant-matter-hub";
-  version = "2.0.60";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "RiDDiX";
     repo = "home-assistant-matter-hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A1E0OJ0BWx2BWHYnaom094dfUHoy+HFzunZXRBfQ0DU=";
+    hash = "sha256-l4ws0/55y/NN1tLrLHBW7wVMUE5zGBM1vObQjhvBIKw=";
   };
 
   # The bundled cli.js imports transitive dependencies (e.g. @noble/curves)
@@ -38,7 +38,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-CqmG+XqAbPev1uLm4M5ywFygQN4Focir0Gdt0GKPyRw=";
+    hash = "sha256-NSe4jquqpkCs4hYPmgyqpKRO3oiBK69XN4TsdRKNRd4=";
   };
 
   __structuredAttrs = true;
