From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigbee2mqtt: 2.14.4 -> 2.15.0
Date: Fri, 01 Jan 2027 14:52:11 +0000
Message-ID: <610181.patch.a07e75b66d8e@nixpkgs.nixlore.dev>
In-Reply-To: <610181@nixpkgs.nixlore.dev>
References: <610181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610181/commits/a07e75b66d8e53ce0e02c56a87e25e07db0ea868
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Koenkk/zigbee2mqtt/releases/tag/2.15.0

(cherry picked from commit de1e3e8a72c8df43bb255b96d14ff59753cc6058)
---
 pkgs/by-name/zi/zigbee2mqtt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zigbee2mqtt/package.nix b/pkgs/by-name/zi/zigbee2mqtt/package.nix
index 9ba3cb30bcac..0f1a61f72f1a 100644
--- a/pkgs/by-name/zi/zigbee2mqtt/package.nix
+++ b/pkgs/by-name/zi/zigbee2mqtt/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zigbee2mqtt";
-  version = "2.14.4";
+  version = "2.15.0";
 
   src = fetchFromGitHub {
     owner = "Koenkk";
     repo = "zigbee2mqtt";
     tag = finalAttrs.version;
-    hash = "sha256-sLAKtCk2c3NBGCOljwZu+ikC/7VHImuok/12jGXa3d8=";
+    hash = "sha256-UVyjfV6oaTQYjCIqdPw3BsWD01qMW0d+AxTulfXicBI=";
   };
 
   postPatch = ''
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-nxDqMWNdjL3EUGL1vw1GQqHMnugxU1J3Xcy0jf3LuBE=";
+    hash = "sha256-f2ThISo8BlsYiEtWeryU3KU1ffaBS1oDfovV36BZMqM=";
   };
 
   nativeBuildInputs = [
