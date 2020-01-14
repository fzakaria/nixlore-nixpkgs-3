From: "Daniel Rafaj" <daniel.rafaj@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove ending dot.
Date: Tue, 14 Jan 2020 16:24:35 +0000
Message-ID: <77688.patch.7b28d12b14ae@nixpkgs.nixlore.dev>
In-Reply-To: <77688@nixpkgs.nixlore.dev>
References: <77688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77688/commits/7b28d12b14aec519fe76d2dc57d3125130d178a8
X-GitHub-Login: danielstaleiny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/robo3t/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/robo3t/default.nix b/pkgs/applications/misc/robo3t/default.nix
index 54727be2f7c1..2754fd576240 100644
--- a/pkgs/applications/misc/robo3t/default.nix
+++ b/pkgs/applications/misc/robo3t/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = https://robomongo.org/;
-    description = "Query GUI for mongodb. Formerly called Robomongo.";
+    description = "Query GUI for mongodb. Formerly called Robomongo";
     platforms = [ "x86_64-linux" ];
     license = stdenv.lib.licenses.gpl3;
     maintainers = [ stdenv.lib.maintainers.eperuffo ];
