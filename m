From: "Kasifrasi" <ardit.abrashi03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] readest: 0.12.20 -> 0.12.26
Date: Sun, 20 Dec 2026 01:29:11 +0000
Message-ID: <604890.patch.c2efa7faabdd@nixpkgs.nixlore.dev>
In-Reply-To: <604890@nixpkgs.nixlore.dev>
References: <604890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604890/commits/c2efa7faabdd289509148f43b71c50a8e06e489a
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220012911.uupFhjRR_LxziMEvNax7DXelpCl9JoBjpJ6lYn7d97Y@z>

---
 pkgs/by-name/re/readest/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 688e212017b1..3d9289da6b69 100644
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
 
