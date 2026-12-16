From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: 4.20.4 -> 4.20.5
Date: Wed, 16 Dec 2026 02:04:15 +0000
Message-ID: <603030.patch.201489db8bab@nixpkgs.nixlore.dev>
In-Reply-To: <603030@nixpkgs.nixlore.dev>
References: <603030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603030/commits/201489db8bab126105b3a144f1b864fba4672952
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadow-maint/shadow/releases/tag/4.20.5

fixes CVE-2026-150246

(cherry picked from commit 97b5455393dcf4dd9351b99b05ad15f41fe29a4e)
---
 pkgs/by-name/sh/shadow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 2eb082b7978e..bcb3d027d16a 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -33,13 +33,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadow";
-  version = "4.20.4";
+  version = "4.20.5";
 
   src = fetchFromGitHub {
     owner = "shadow-maint";
     repo = "shadow";
     tag = finalAttrs.version;
-    hash = "sha256-GQEKnH3un4TYhmyDBdBKTw2gry62tmG/M6l4j8N6PR0=";
+    hash = "sha256-MzIxRtb3RnTCq81e3gmAjGirTrTQE+kOEDKNv3O5bik=";
   };
 
   outputs = [
