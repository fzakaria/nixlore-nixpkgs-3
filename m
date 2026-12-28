From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autosuspend: 11.3.0 -> 11.4.0
Date: Mon, 28 Dec 2026 16:24:12 +0000
Message-ID: <608556.patch.4ffec2590501@nixpkgs.nixlore.dev>
In-Reply-To: <608556@nixpkgs.nixlore.dev>
References: <608556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608556/commits/4ffec25905010eb0bd51cf382a2d1e71d89ecba2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/languitar/autosuspend/compare/v11.3.0...v11.4.0

Changelog: https://github.com/languitar/autosuspend/releases/tag/v11.4.0
---
 pkgs/by-name/au/autosuspend/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
index 1346a62a025d..cc892bd04e0d 100644
--- a/pkgs/by-name/au/autosuspend/package.nix
+++ b/pkgs/by-name/au/autosuspend/package.nix
@@ -11,7 +11,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "autosuspend";
-  version = "11.3.0";
+  version = "11.4.0";
   pyproject = true;
 
   outputs = [
@@ -24,7 +24,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "languitar";
     repo = "autosuspend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KG1Cv3Fmdf3VDdZR+k0SeA97g6R+oI6+NgtaWHWPVUQ=";
+    hash = "sha256-1COS8wVW+tP0Zcuc2mQ46/UhACGyPmOZs1pSqZ/2dJY=";
   };
 
   postPatch = ''
