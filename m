From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.13.0 -> 0.14.0
Date: Sun, 27 Dec 2026 18:45:06 +0000
Message-ID: <608166.patch.9bfc8db327d2@nixpkgs.nixlore.dev>
In-Reply-To: <608166@nixpkgs.nixlore.dev>
References: <608166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608166/commits/9bfc8db327d2d820565f900621dac3044cca3862
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufae/parla/compare/0.13.0...0.14.0

Changelog: https://github.com/trufae/parla/releases/tag/0.14.0
---
 pkgs/by-name/pa/parla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index 0ca6ebd0ed32..deb500f8956f 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.13.0";
+  version = "0.14.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-nixN71YYgH7IYnIu0afTOd7anBv9QOLoEnytj8PM5p0=";
+    hash = "sha256-fo+O7cO+elx8hd3S1SmkMheOvKD9kzUavGEBaHZlZoE=";
   };
 
   postPatch = ''
