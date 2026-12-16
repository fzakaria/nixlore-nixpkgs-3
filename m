From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: 4.20.4 -> 4.20.5
Date: Wed, 16 Dec 2026 02:04:06 +0000
Message-ID: <603029.patch.460b58503c02@nixpkgs.nixlore.dev>
In-Reply-To: <603029@nixpkgs.nixlore.dev>
References: <603029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603029/commits/460b58503c021b10ac2fa3d6965d60ba94f4b609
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
index 7da78f0868ce..1c6f26d30de7 100644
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
