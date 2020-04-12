From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] fix missing semicolon pkgs/development/libraries/gvfs/default.nix
Date: Sun, 12 Apr 2020 20:51:07 +0000
Message-ID: <85103.patch.b4d36333d34d@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/b4d36333d34d7ae8f8bb00623daa837c173a2016
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Cole Helbling <cole.e.helbling@outlook.com>
---
 pkgs/development/libraries/gvfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gvfs/default.nix b/pkgs/development/libraries/gvfs/default.nix
index d734315868ca..b3e01d4d03fa 100644
--- a/pkgs/development/libraries/gvfs/default.nix
+++ b/pkgs/development/libraries/gvfs/default.nix
@@ -121,7 +121,7 @@ stdenv.mkDerivation rec {
       packageName = pname;
     };
     propagateEnv = {
-      GIO_EXTRA_MODULES = "%out%/lib/gio/modules"
+      GIO_EXTRA_MODULES = "%out%/lib/gio/modules";
     };
   };
 
