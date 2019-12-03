From: "nek0" <nek0@nek0.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] restya-board: remove obsolete build dependency
Date: Tue, 03 Dec 2019 03:24:48 +0000
Message-ID: <74888.patch.1788aebccca0@nixpkgs.nixlore.dev>
In-Reply-To: <74888@nixpkgs.nixlore.dev>
References: <74888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74888/commits/1788aebccca027246fedcd534fb4a75b0489641f
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/restya-board/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/restya-board/default.nix b/pkgs/servers/web-apps/restya-board/default.nix
index 71fa87a57e12..b3dc7815b4f3 100644
--- a/pkgs/servers/web-apps/restya-board/default.nix
+++ b/pkgs/servers/web-apps/restya-board/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchFromGitHub, unzip }:
+{ stdenv, fetchurl, fetchFromGitHub }:
 
 let
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     sha256 = "0vba8qrg28a5g2ax7xzdp5j2wgl4v7cgasbzhhdji29qjfrldgbf";
   };
 
-  nativeBuildInputs = [ unzip ];
+  nativeBuildInputs = [ ];
 
   outputs = [ "out" ];
 
