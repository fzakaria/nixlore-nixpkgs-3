From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] Update pkgs/tools/networking/openconnect_pa/default.nix
Date: Sat, 17 Nov 2018 16:43:58 +0000
Message-ID: <50513.patch.b8ff9f5cf195@nixpkgs.nixlore.dev>
In-Reply-To: <50513@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513/commits/b8ff9f5cf195467e68496f99d1036ac6f22f4b3c
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: chessai <chessai@users.noreply.github.com>
---
 pkgs/tools/networking/openconnect_pa/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
index 83e7cac14f10..5b74614cb31d 100644
--- a/pkgs/tools/networking/openconnect_pa/default.nix
+++ b/pkgs/tools/networking/openconnect_pa/default.nix
@@ -15,7 +15,6 @@ in stdenv.mkDerivation {
     sha256 = "0ywacqs3nncr2gpjjcz2yc9c6v4ifjssh0vb07h0qff06whqhdax"; 
   };
 
-  outputs = [ "out" ];
 
   preConfigure = ''
       export PKG_CONFIG=${pkgconfig}/bin/pkg-config
