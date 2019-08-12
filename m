From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/30] seadrive-daemon: improve description
Date: Mon, 12 Aug 2019 20:14:30 +0000
Message-ID: <66540.patch.236b86d7408d@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/236b86d7408dec5f5e4dd33ef88f9dd259d34ff5
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fit contribution guidelines
---
 pkgs/applications/networking/seadrive-daemon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index d2fcb0ee834c..948df5951573 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -46,7 +46,7 @@ in stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://www.seafile.com/en/home/";
-    description = "The SeaDrive client enables you to access files on the Seafile server without syncing to local disk. It works like a network drive.";
+    description = "Enables you to access files on the Seafile server without syncing to local disk. It works like a network drive";
     platforms = [ "x86_64-linux" ];
     license = stdenv.lib.licenses.unfree;
   };
