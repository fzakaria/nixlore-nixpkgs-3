From: "bloominstrong" <github@mail.bloominstrong.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn: 2.6.23 -> 2.6.24
Date: Sat, 26 Dec 2026 05:08:24 +0000
Message-ID: <607519.patch.a96aad145040@nixpkgs.nixlore.dev>
In-Reply-To: <607519@nixpkgs.nixlore.dev>
References: <607519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607519/commits/a96aad1450400c9da876114ce3a4bf5f5fed124a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 484bd16e0975506b9d298cf20d19309953350d7d)
---
 pkgs/tools/networking/openvpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index 3aca471c2a70..aa9ad351e84b 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvpn";
-  version = "2.6.23";
+  version = "2.6.24";
 
   src = fetchurl {
     url = "https://swupdate.openvpn.net/community/releases/openvpn-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QEHHCRYr7BMlq/WqjPJ6JVzEd8Y0sV7jEEEccB/ECpY=";
+    hash = "sha256-FZvUArrB37pKr7Ahv3iL5qGLIjjRIU1g/cZxOnLPHzI=";
   };
 
   nativeBuildInputs = [
