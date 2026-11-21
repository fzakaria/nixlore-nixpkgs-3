From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] tinymediamanager: 5.3.4 -> 5.3.6
Date: Sat, 21 Nov 2026 12:31:22 +0000
Message-ID: <591265.patch.66d7d4766958@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/66d7d47669584cea57a1f826e5f6185937c7808c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinymediamanager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
index 0287664e6d26..5c7d172dae9c 100644
--- a/pkgs/by-name/ti/tinymediamanager/package.nix
+++ b/pkgs/by-name/ti/tinymediamanager/package.nix
@@ -48,15 +48,15 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "tinyMediaManager";
-  version = "5.3.4";
+  version = "5.3.6";
 
-  mvnHash = "sha256-9fKSIDQ5MJAeyqzm1SM8vJ2LjPsNW8j6yJUL9U4jtZ4=";
+  mvnHash = "sha256-cVtZ5qMJ/9eaaIHWYNokwhhHBItzPwqhTdb5GhoSqqg=";
 
   src = fetchFromGitLab {
     owner = "tinyMediaManager";
     repo = "tinyMediaManager";
     tag = "tinyMediaManager-${version}";
-    hash = "sha256-zGR8iHs6zQNV0uwWD3/fFdplwwVrz828kg+w5Un2qVA=";
+    hash = "sha256-yGvcf9mfbAnCCbB+/U7y8fYj8MJXMx1QtGTFhv1qjO4=";
   };
 
   # remove other builds from pom.xml to speed up build
