From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pupdate: 5.10.2 -> 5.12.1
Date: Tue, 15 Dec 2026 18:32:11 +0000
Message-ID: <602898.patch.070544668d3b@nixpkgs.nixlore.dev>
In-Reply-To: <602898@nixpkgs.nixlore.dev>
References: <602898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602898/commits/070544668d3b743d62f41fcdde932facbce2fd96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pupdate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pupdate/package.nix b/pkgs/by-name/pu/pupdate/package.nix
index 3f43572b1d87..9840dfd6ad27 100644
--- a/pkgs/by-name/pu/pupdate/package.nix
+++ b/pkgs/by-name/pu/pupdate/package.nix
@@ -9,7 +9,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "pupdate";
-  version = "5.10.2";
+  version = "5.12.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ buildDotnetModule (finalAttrs: {
     owner = "mattpannella";
     repo = "pupdate";
     tag = finalAttrs.version;
-    hash = "sha256-up5teudXfI9RKRePp/pCs0ubXKDp8jU6uA1a40OX1x8=";
+    hash = "sha256-LDfZ+9T/azuV9kG64oOqPpNCiVVpVxUeWYjz+zUrOQE=";
   };
 
   projectFile = "pupdate.csproj";
