From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanobench: 4.6.0 -> 4.7.0
Date: Sat, 26 Dec 2026 03:29:28 +0000
Message-ID: <607491.patch.9bb26ca61b54@nixpkgs.nixlore.dev>
In-Reply-To: <607491@nixpkgs.nixlore.dev>
References: <607491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607491/commits/9bb26ca61b54a973094312ac9c6c2948b4151d33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanobench/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nanobench/package.nix b/pkgs/by-name/na/nanobench/package.nix
index df6e080050a4..dc3c1c75cdc8 100644
--- a/pkgs/by-name/na/nanobench/package.nix
+++ b/pkgs/by-name/na/nanobench/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nanobench";
-  version = "4.6.0";
+  version = "4.7.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "martinus";
     repo = "nanobench";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FN/w20icNirj3ah0l7FNvG8ooZcAaZCKVtag9Rv7nn8=";
+    hash = "sha256-oEviWF9xxdvXLFtliAji4NmJBr03dpmwAZdYOfK9e0M=";
   };
 
   nativeBuildInputs = [ cmake ];
