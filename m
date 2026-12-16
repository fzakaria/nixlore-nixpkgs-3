From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rea: 7.0.0 -> 7.1.0
Date: Wed, 16 Dec 2026 18:24:41 +0000
Message-ID: <603325.patch.f2683c0a1e84@nixpkgs.nixlore.dev>
In-Reply-To: <603325@nixpkgs.nixlore.dev>
References: <603325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603325/commits/f2683c0a1e8483c4450861a4741d28c7ba6cbbcd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rea/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index 2e3497ba0dc7..e960ce2c01b0 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "rea";
-  version = "7.0.0";
+  version = "7.1.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildNpmPackage (finalAttrs: {
     owner = "morluto";
     repo = "rea";
     tag = "rea-agents-${finalAttrs.version}";
-    hash = "sha256-+DA+CxBJEP01art536xBq9KLHjry7EulyO2Y1nPtB1k=";
+    hash = "sha256-z2vRwBQ5mYwGiCGNWqPXWOKd2KtoQuRBqfk5CVEopaU=";
   };
 
-  npmDepsHash = "sha256-byW3BYgr6QA34y3ohF+fACw9cmPDImS1JrebCbfT2oA=";
+  npmDepsHash = "sha256-j/9FPLiyrpq2ztrVIsyx3rjGds2c/hygSYfLvmSiyoY=";
 
   npmFlags = [ "--ignore-scripts" ];
 
