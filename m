From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trdl-client: 0.14.2 -> 0.15.0
Date: Fri, 18 Dec 2026 13:08:24 +0000
Message-ID: <604205.patch.35b5c1e692a7@nixpkgs.nixlore.dev>
In-Reply-To: <604205@nixpkgs.nixlore.dev>
References: <604205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604205/commits/35b5c1e692a7614e54a6ee41f9d3f569a18b635c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trdl-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trdl-client/package.nix b/pkgs/by-name/tr/trdl-client/package.nix
index e3515f4488db..7a3b16123f50 100644
--- a/pkgs/by-name/tr/trdl-client/package.nix
+++ b/pkgs/by-name/tr/trdl-client/package.nix
@@ -6,18 +6,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "trdl-client";
-  version = "0.14.2";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "trdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T1c8mfcLw5p3YvGrW5tTqpX1aACrNsX2COsTsqiuDX8=";
+    hash = "sha256-zDgqMvaU/WyRPLSHswOOlOxDeO7bNbGrYJ2uudpAxoI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/client";
 
-  vendorHash = "sha256-MEcoHb3EPDiag3AiBnYvgYN4EJdF1cURH1rmMT3EDw0=";
+  vendorHash = "sha256-j764hDJibcRHdmMhm4jz91J7xsvpHaQxTKByvaUVDNo=";
 
   subPackages = [ "cmd/trdl" ];
 
