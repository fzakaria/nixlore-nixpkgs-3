From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.1.35 -> 8.1.37
Date: Wed, 23 Dec 2026 17:35:22 +0000
Message-ID: <606556.patch.2f91074fddf5@nixpkgs.nixlore.dev>
In-Reply-To: <606556@nixpkgs.nixlore.dev>
References: <606556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606556/commits/2f91074fddf54cac54cfe620ee3a9b61189e4ab0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 95c2230a68f2..0758f45cc64f 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.35";
+  version = "8.1.37";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yAcyHeyDuM83NSsmlXqdjuTFWOUmJho4x2+qmPbluGE=";
+    hash = "sha256-n90NfraLyOCEDotLa46YsgDRjtdFd9+BRGrRn1OQk2g=";
   };
 
   vendorHash = "sha256-0Z+YLc70yYGHhsEqqLoHCsZe5n9lIFLiRQ+yzejqDfg=";
