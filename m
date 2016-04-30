From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] BittorrentSync 1.4: changed mirror - removed comment
Date: Sat, 30 Apr 2016 13:18:57 +0000
Message-ID: <15101.patch.0fe22a64fb76@nixpkgs.nixlore.dev>
In-Reply-To: <15101@nixpkgs.nixlore.dev>
References: <15101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15101/commits/0fe22a64fb76f606467c185971b268919432e873
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/bittorrentsync/1.4.x.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/bittorrentsync/1.4.x.nix b/pkgs/applications/networking/bittorrentsync/1.4.x.nix
index 8b2f38b820a3..c16df66e6e2d 100644
--- a/pkgs/applications/networking/bittorrentsync/1.4.x.nix
+++ b/pkgs/applications/networking/bittorrentsync/1.4.x.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
   version = "1.4.110";
 
   src  = fetchurl {
-    #url  = "http://syncapp.bittorrent.com/${version}/btsync_${arch}-${version}.tar.gz";
     url  = "http://archive.yeasoft.net/btsync/${version}/btsync_${arch}-${version}.tar.gz";
     inherit sha256;
   };
