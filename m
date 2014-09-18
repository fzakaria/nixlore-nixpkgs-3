From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Switched package name to lua51_zip, rebased, fixed conflicts
Date: Thu, 18 Sep 2014 07:10:49 +0000
Message-ID: <4138.patch.c3cc0987eff1@nixpkgs.nixlore.dev>
In-Reply-To: <4138@nixpkgs.nixlore.dev>
References: <4138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4138/commits/c3cc0987eff140fa2f59e6a3e4bb5c1f788878aa
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7cdd528ebba2..0b9e33ea1bcf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3694,7 +3694,7 @@ let
   lua5_expat = callPackage ../development/interpreters/lua-5/expat.nix {};
   lua5_filesystem = callPackage ../development/interpreters/lua-5/filesystem.nix {};
   lua51_filesystem = lua5_filesystem.override { lua5=lua5_1; };
-  lua5_zip = callPackage ../development/interpreters/lua-5/zip.nix { };
+  lua51_zip = callPackage ../development/interpreters/lua-5/zip.nix { };
   lua5_sec = callPackage ../development/interpreters/lua-5/sec.nix { };
 
   luarocks = callPackage ../development/tools/misc/luarocks {
