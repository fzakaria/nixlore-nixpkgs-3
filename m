From: "Paolo Barbolini" <paolo.barbolini@m4ss.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: 3.5.0 -> 3.5.1
Date: Sat, 19 Dec 2026 10:42:06 +0000
Message-ID: <604603.patch.732b27bdcbe8@nixpkgs.nixlore.dev>
In-Reply-To: <604603@nixpkgs.nixlore.dev>
References: <604603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604603/commits/732b27bdcbe833e5924cb7df254fd063442048e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.haproxy.org/download/3.5/src/CHANGELOG

(cherry picked from commit 3dbc51ce169938bd21f196e59734367139eb003a)
---
 pkgs/by-name/ha/haproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index 8c13af3f6250..fe7a195c1c44 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -39,11 +39,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "haproxy";
-  version = "3.5.0";
+  version = "3.5.1";
 
   src = fetchurl {
     url = "https://www.haproxy.org/download/${lib.versions.majorMinor finalAttrs.version}/src/haproxy-${finalAttrs.version}.tar.gz";
-    hash = "sha256-CwIO85+dxOqh4nu7ZshXZmu/BWRTAVP+St9m/WKSTWw=";
+    hash = "sha256-o5E9gC42Tf5r59TM6ktSlgFntacGCTOiYrkEs5JC7J8=";
   };
 
   buildInputs = [
