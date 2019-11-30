From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] libinsane: fix homepage
Date: Sat, 30 Nov 2019 11:59:53 +0000
Message-ID: <74732.patch.2b406c08c2f6@nixpkgs.nixlore.dev>
In-Reply-To: <74732@nixpkgs.nixlore.dev>
References: <74732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74732/commits/2b406c08c2f6244e86275996b4fec7266b13469f
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libinsane/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libinsane/default.nix b/pkgs/development/libraries/libinsane/default.nix
index b3acabc8a279..79fe614d5edd 100644
--- a/pkgs/development/libraries/libinsane/default.nix
+++ b/pkgs/development/libraries/libinsane/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Crossplatform access to image scanners (paper eaters only)";
-    inherit (src) homepage;
+    homepage = "https://openpaper.work/en/projects/";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ lib.maintainers.symphorien ];
   };
