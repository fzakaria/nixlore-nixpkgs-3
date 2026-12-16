From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: 3.4.2 -> 3.4.3
Date: Wed, 16 Dec 2026 17:37:01 +0000
Message-ID: <603295.patch.c1b14c706a57@nixpkgs.nixlore.dev>
In-Reply-To: <603295@nixpkgs.nixlore.dev>
References: <603295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603295/commits/c1b14c706a572a8dc1d970d29e8e920cd2933f61
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/immich-app/immich/releases/tag/v3.4.3
---
 pkgs/by-name/im/immich/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 4ec1ae5beac3..ea63e9393add 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -112,7 +112,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
-  version = "3.4.2";
+  version = "3.4.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "immich-app";
     repo = "immich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7/deC9JvYx9ZrILeVhUCwkyxpNhyhxvIWTGxV/2YW1c=";
+    hash = "sha256-VRvivPBG5gx8EoJo5wVnWssHW7NoGYAgotaezHrGM5k=";
   };
 
   pnpmDeps = fetchPnpmDeps {
