From: "Daniel Rafaj" <danielstaleiny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add Robomongo keyword so users can find it by searching 'robomongo' This should make it easier to find robomongo package under robo3t
Date: Tue, 14 Jan 2020 16:24:34 +0000
Message-ID: <77688.patch.69d2adcff36d@nixpkgs.nixlore.dev>
In-Reply-To: <77688@nixpkgs.nixlore.dev>
References: <77688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77688/commits/69d2adcff36dad7266651a76ba596bb0747e78b3
X-GitHub-Login: danielstaleiny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/robo3t/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/robo3t/default.nix b/pkgs/applications/misc/robo3t/default.nix
index 00640be6c74a..54727be2f7c1 100644
--- a/pkgs/applications/misc/robo3t/default.nix
+++ b/pkgs/applications/misc/robo3t/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = https://robomongo.org/;
-    description = "Query GUI for mongodb";
+    description = "Query GUI for mongodb. Formerly called Robomongo.";
     platforms = [ "x86_64-linux" ];
     license = stdenv.lib.licenses.gpl3;
     maintainers = [ stdenv.lib.maintainers.eperuffo ];
