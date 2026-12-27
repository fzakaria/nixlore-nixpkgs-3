From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pupdate: 5.12.1 -> 5.13.0
Date: Sun, 27 Dec 2026 17:25:22 +0000
Message-ID: <608137.patch.a789f7157faa@nixpkgs.nixlore.dev>
In-Reply-To: <608137@nixpkgs.nixlore.dev>
References: <608137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608137/commits/a789f7157faae3aeddb26c38dfe9f41117f6d7aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pupdate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pupdate/package.nix b/pkgs/by-name/pu/pupdate/package.nix
index 9840dfd6ad27..becc95f85f0a 100644
--- a/pkgs/by-name/pu/pupdate/package.nix
+++ b/pkgs/by-name/pu/pupdate/package.nix
@@ -9,7 +9,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "pupdate";
-  version = "5.12.1";
+  version = "5.13.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ buildDotnetModule (finalAttrs: {
     owner = "mattpannella";
     repo = "pupdate";
     tag = finalAttrs.version;
-    hash = "sha256-LDfZ+9T/azuV9kG64oOqPpNCiVVpVxUeWYjz+zUrOQE=";
+    hash = "sha256-yXStZWjUU0mh3kwGk1dVVshhY/UztmHQdd9ODcBGBf8=";
   };
 
   projectFile = "pupdate.csproj";
