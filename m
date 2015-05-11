From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Switch to gcc 5
Date: Mon, 11 May 2015 11:42:58 +0000
Message-ID: <7807.patch.4d6a071d6e41@nixpkgs.nixlore.dev>
In-Reply-To: <7807@nixpkgs.nixlore.dev>
References: <7807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7807/commits/4d6a071d6e41d068731454fcd1c3f825d3d0a91a
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 339563fddf19..ccb8ad4c0b6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3508,7 +3508,7 @@ let
 
   gambit = callPackage ../development/compilers/gambit { };
 
-  gcc       = gcc48;
+  gcc       = gcc5;
   gcc_multi = gcc48_multi;
 
   gccApple = throw "gccApple is no longer supported";
