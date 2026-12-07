From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/77] mongodb-compass: 1.53.4 -> 1.54.0
Date: Mon, 07 Dec 2026 12:51:28 +0000
Message-ID: <598753.patch.25ceadc92d7d@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/25ceadc92d7db7a5ceb258598fb668e37b27575c
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-compass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 84cf1f955b98..c143da7bfb27 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -52,7 +52,7 @@
 
 let
   pname = "mongodb-compass";
-  version = "1.53.4";
+  version = "1.54.0";
 
   selectSystem =
     attrs:
@@ -66,8 +66,8 @@ let
       }
     }";
     hash = selectSystem {
-      x86_64-linux = "sha256-33jfWjCsN1EodwNrG/J6ny5L9Y3qTxFzBOmuS+YFVS4=";
-      aarch64-darwin = "sha256-WeggpBXEPPj/euA4sqP9O0AbDawF4U3QrLCJGjDIBdg=";
+      x86_64-linux = "sha256-o063vOyThWTKXTwYLjthhxnavovx8HeOYbt0BFwLWy4=";
+      aarch64-darwin = "sha256-IOlpjz55/PwXyg/3XxjoFqjmGWC2qklSBGPUd8dIcZ8=";
     };
   };
 
