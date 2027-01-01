From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nrsc5: 3.2.0 -> 3.3.1
Date: Fri, 01 Jan 2027 01:54:15 +0000
Message-ID: <610021.patch.fcf3e67b9eab@nixpkgs.nixlore.dev>
In-Reply-To: <610021@nixpkgs.nixlore.dev>
References: <610021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610021/commits/fcf3e67b9eabfca32ce44fef9b38f16e915d3baa
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrsc5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nr/nrsc5/package.nix b/pkgs/by-name/nr/nrsc5/package.nix
index 73e3d0cb72f8..c0bec812268e 100644
--- a/pkgs/by-name/nr/nrsc5/package.nix
+++ b/pkgs/by-name/nr/nrsc5/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nrsc5";
-  version = "3.2.0";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "theori-io";
     repo = "nrsc5";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0YTkgTxXBSu4AHBx6ry07WW8T/9UR7n4g/lXBVW23A0=";
+    hash = "sha256-TIvzymrbUutX7mjoGUc2/9DqeyAFDOFkVPRLI2bc5gI=";
   };
 
   postUnpack = ''
