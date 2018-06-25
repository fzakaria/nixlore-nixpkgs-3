From: "Oyren" <m.scheuren@oyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] fix path
Date: Mon, 25 Jun 2018 15:31:26 +0000
Message-ID: <42574.patch.af8bebef595e@nixpkgs.nixlore.dev>
In-Reply-To: <42574@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574/commits/af8bebef595e9206b8a56d299b32b72db44fafbe
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fae64a46ecb..ba7e75e8b182 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18719,7 +18719,7 @@ with pkgs;
     erlang = erlangR18;
   };
   
-  write_stylus = callPackage ../applications/office/write_stylus { };
+  write_stylus = callPackage ../applications/graphics/write_stylus/ { };
 
   alsamixer.app = callPackage ../applications/window-managers/windowmaker/dockapps/alsamixer.app.nix { };
 
