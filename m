From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-compass: 1.53.4 -> 1.54.0
Date: Wed, 16 Dec 2026 10:27:18 +0000
Message-ID: <603138.patch.25ceadc92d7d@nixpkgs.nixlore.dev>
In-Reply-To: <603138@nixpkgs.nixlore.dev>
References: <603138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603138/commits/25ceadc92d7db7a5ceb258598fb668e37b27575c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216102718.OUOZnN47w3fMSRTFTUG4EeccSOErkTDsC2SlUcF7DNU@z>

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
 
