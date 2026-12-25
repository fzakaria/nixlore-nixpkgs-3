From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umap: fix build
Date: Fri, 25 Dec 2026 18:02:16 +0000
Message-ID: <607324.patch.8fe9766395e7@nixpkgs.nixlore.dev>
In-Reply-To: <607324@nixpkgs.nixlore.dev>
References: <607324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607324/commits/8fe9766395e715c6df2d832b1d94ae190fb34957
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/um/umap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix
index 31d7fc52aa0e..95bbb65bada8 100644
--- a/pkgs/by-name/um/umap/package.nix
+++ b/pkgs/by-name/um/umap/package.nix
@@ -18,7 +18,7 @@ let
 
 in
 python.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "umap";
+  pname = "umap-project";
   version = "3.8.1";
   pyproject = true;
 
