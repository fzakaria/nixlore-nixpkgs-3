From: "oyren" <m.scheuren@oyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] fix trailing slash
Date: Mon, 25 Jun 2018 15:31:27 +0000
Message-ID: <42574.patch.ccfaf49fd735@nixpkgs.nixlore.dev>
In-Reply-To: <42574@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574/commits/ccfaf49fd7355f7553075e96c5bc4f50a1f00f0f
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba7e75e8b182..78389fff8c07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18719,7 +18719,7 @@ with pkgs;
     erlang = erlangR18;
   };
   
-  write_stylus = callPackage ../applications/graphics/write_stylus/ { };
+  write_stylus = callPackage ../applications/graphics/write_stylus { };
 
   alsamixer.app = callPackage ../applications/window-managers/windowmaker/dockapps/alsamixer.app.nix { };
 
