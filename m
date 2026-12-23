From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davmail: 7.1.0 -> 7.2.0
Date: Wed, 23 Dec 2026 14:44:33 +0000
Message-ID: <606460.patch.37b9bbb72db7@nixpkgs.nixlore.dev>
In-Reply-To: <606460@nixpkgs.nixlore.dev>
References: <606460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606460/commits/37b9bbb72db732d2d6da2992abd5b33a8a05d030
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8c0b280e6921a15b97c752cc88ea3cfa4cf037b)
---
 pkgs/by-name/da/davmail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
index 93644598af2b..7261216a0175 100644
--- a/pkgs/by-name/da/davmail/package.nix
+++ b/pkgs/by-name/da/davmail/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "davmail";
-  version = "7.1.0";
+  version = "7.2.0";
 
   src = fetchFromGitHub {
     owner = "mguessan";
     repo = "davmail";
     tag = finalAttrs.version;
-    hash = "sha256-Fz85n5lmjYmxa1upnDsFCHkR/veGEPe74CHcn6/E9EM=";
+    hash = "sha256-XiSUFaGTtbL8vnSgDTmzlkMZGbm7HUHTqVDziTccxKU=";
   };
 
   buildPhase = ''
