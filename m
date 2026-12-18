From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt-llm: 0.8.0 -> 0.9.0
Date: Fri, 18 Dec 2026 17:57:09 +0000
Message-ID: <604330.patch.cee11dc17071@nixpkgs.nixlore.dev>
In-Reply-To: <604330@nixpkgs.nixlore.dev>
References: <604330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604330/commits/cee11dc170714823bc33734bff7b3b6c6bca2ce2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jesdga95/basalt/compare/v0.8.0...v0.9.0

Changelog: https://github.com/jesdga95/basalt/releases/tag/v0.9.0
---
 pkgs/by-name/ba/basalt-llm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basalt-llm/package.nix b/pkgs/by-name/ba/basalt-llm/package.nix
index 0859e52a3515..3065e6377a37 100644
--- a/pkgs/by-name/ba/basalt-llm/package.nix
+++ b/pkgs/by-name/ba/basalt-llm/package.nix
@@ -41,7 +41,7 @@ let
 in
 backendStdenv.mkDerivation (finalAttrs: {
   pname = "basalt-llm";
-  version = "0.8.0";
+  version = "0.9.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -50,7 +50,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     owner = "jesdga95";
     repo = "basalt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3gClVGppM6rMLjKafJuoxM9eh6tGiPnTrbMK2LQ/ulU=";
+    hash = "sha256-pVc6uPl8KPRC6PIdchGhMiiU0kIm5lKJccZl5Tof8s4=";
   };
 
   postPatch =
