From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: file builds fine on OS X
Date: Wed, 04 Feb 2015 19:13:34 +0000
Message-ID: <6151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6151
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No troubles identified so far

```
diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index 0158209..ae7b628 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -13,6 +13,6 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "http://darwinsys.com/file";
     description = "A program that shows the type of files";
-    platforms = with stdenv.lib.platforms; allBut darwin;
+    platforms = with stdenv.lib.platforms; all;
   };
 }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6151
