From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggml: 1.1.1 -> 1.2.0
Date: Mon, 14 Dec 2026 12:15:30 +0000
Message-ID: <602299.patch.b23cc0ca6799@nixpkgs.nixlore.dev>
In-Reply-To: <602299@nixpkgs.nixlore.dev>
References: <602299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602299/commits/b23cc0ca6799577827a6e51a70b70172ecfc52d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gg/ggml/package.nix b/pkgs/by-name/gg/ggml/package.nix
index b6d5296c38f8..d0bd39c66785 100644
--- a/pkgs/by-name/gg/ggml/package.nix
+++ b/pkgs/by-name/gg/ggml/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ggml";
-  version = "1.1.1";
+  version = "1.2.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ggml-org";
     repo = "ggml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ojZTJv0nbzk6iYvFfyxj5Cq2LBpB/xkxMbhTFWAdMHo=";
+    hash = "sha256-LVz7txSf2+YdaHHOdPqNacSq+BmC/73yrqr6GTDgvHU=";
   };
 
   # The cmake package does not handle absolute CMAKE_INSTALL_LIBDIR and CMAKE_INSTALL_INCLUDEDIR
