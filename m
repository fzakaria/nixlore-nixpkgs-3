From: "Kasifrasi" <ardit.abrashi03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] readest: 0.12.20 -> 0.12.26
Date: Wed, 23 Dec 2026 21:32:03 +0000
Message-ID: <606650.patch.30a66dc7ee76@nixpkgs.nixlore.dev>
In-Reply-To: <606650@nixpkgs.nixlore.dev>
References: <606650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606650/commits/30a66dc7ee764d5cc8354507f2b31888e2f2b166
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2efa7faabdd289509148f43b71c50a8e06e489a)
---
 pkgs/by-name/re/readest/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index cd1699c9c34d..d77eb387218c 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -30,13 +30,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "readest";
-  version = "0.12.20";
+  version = "0.12.26";
 
   src = fetchFromGitHub {
     owner = "readest";
     repo = "readest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7rAQwden1p9zL7gCn54H0mT/XtjmWlwZ2GA9hr4FyRU=";
+    hash = "sha256-iwV26TF7/TOxIS0eghfxdkILt+DfFD1eMoJbofzZ8Us=";
     fetchSubmodules = true;
   };
 
@@ -65,11 +65,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 5;
-    hash = "sha256-sFWLTnf5WHNv2qVNkJbZD2iXSXBH3jvTOEdKLjwK7V4=";
+    hash = "sha256-IKEhkEWNI1jclessSFKxUNmDnGtiLRhntVX9tEzeC2Y=";
   };
 
   cargoRoot = "../..";
-  cargoHash = "sha256-gG1u9jMtYMEOnmzzWsWdG8otjCdxmX+dthalUYFaNGU=";
+  cargoHash = "sha256-ojlnuxI5XFLRGFU3Y9PRVeMjYo05myeqWrTzpUEZE8M=";
 
   buildAndTestSubdir = "src-tauri";
 
