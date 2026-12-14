From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemmy-ui: 0.19.21 -> 0.19.22
Date: Mon, 14 Dec 2026 04:05:05 +0000
Message-ID: <602175.patch.fcbdead3330d@nixpkgs.nixlore.dev>
In-Reply-To: <602175@nixpkgs.nixlore.dev>
References: <602175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602175/commits/fcbdead3330d10a59a082e0821f7d72ffa4fdf7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c79c57855a621b47e4cfafa3df12f3223145ffab)
---
 pkgs/by-name/le/lemmy-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lemmy-ui/package.nix b/pkgs/by-name/le/lemmy-ui/package.nix
index 9c0abee7a9c2..722a69e9c198 100644
--- a/pkgs/by-name/le/lemmy-ui/package.nix
+++ b/pkgs/by-name/le/lemmy-ui/package.nix
@@ -14,14 +14,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lemmy-ui";
-  version = "0.19.21";
+  version = "0.19.22";
 
   src = fetchFromGitHub {
     owner = "LemmyNet";
     repo = "lemmy-ui";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-2M5noLwLo6x44dfrwLkz+X3BUpSiWoXmoahGGT94yak=";
+    hash = "sha256-+MbZbQT1HxTuBru2gwd+YzE91faoSMT0G11MHeRqr0E=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-hCyA8hKamPKfxJ8nq7wj+teoihhsijBnLGY6KI5DCbg=";
+    hash = "sha256-slHRaBbao+Ocr5PeTXIfonkKDPfABrke9CHJubNdE3w=";
   };
 
   buildPhase = ''
