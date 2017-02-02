From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] enlightenment.efl: remove openssl 1.0.2 pinning
Date: Thu, 02 Feb 2017 00:58:27 +0000
Message-ID: <22357.patch.3bef4d156dab@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357/commits/3bef4d156daba7a46c1a1ffb44d282a6e271848e
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/enlightenment/default.nix b/pkgs/desktops/enlightenment/default.nix
index 80e57e2ba425..8d0fed6b3d85 100644
--- a/pkgs/desktops/enlightenment/default.nix
+++ b/pkgs/desktops/enlightenment/default.nix
@@ -3,7 +3,6 @@ rec {
   #### CORE EFL
   efl = callPackage ./efl.nix {
     openjpeg = pkgs.openjpeg_1;
-    openssl = pkgs.openssl_1_0_2;
   };
 
   #### WINDOW MANAGER
