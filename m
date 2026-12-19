From: "lainiwa" <26632061+lainiwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coroot: 1.29.0 -> 1.30.3
Date: Sat, 19 Dec 2026 07:58:53 +0000
Message-ID: <604565.patch.f3666d746453@nixpkgs.nixlore.dev>
In-Reply-To: <604565@nixpkgs.nixlore.dev>
References: <604565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604565/commits/f3666d746453d960c9bd3ea9272c14713b5a0bcc
X-GitHub-Login: lainiwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/coroot/coroot/compare/v1.29.0...v1.30.3
---
 pkgs/by-name/co/coroot/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
index 17a45dd0be26..4ed903da12e6 100644
--- a/pkgs/by-name/co/coroot/package.nix
+++ b/pkgs/by-name/co/coroot/package.nix
@@ -12,19 +12,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "coroot";
-  version = "1.29.0";
+  version = "1.30.3";
 
   src = fetchFromGitHub {
     owner = "coroot";
     repo = "coroot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1UT1s/Kt8fnuLc99Wy/xoubfS5zHyjnOTwJOD4yA2WM=";
+    hash = "sha256-k4bnFkSH+1A6A5+8jPAXFN7pNNXbqJ4TiDtfP1i1qZ0=";
   };
 
-  vendorHash = "sha256-QB5jz+ks9naRM7KvlxXUkMcTTtmy0SQXkfxGx/vh3W4=";
+  vendorHash = "sha256-DftaEvJJVJrH5wBwY/yJBx79vDBIj61lxsjAQzEKZZk=";
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/front";
-    hash = "sha256-NrlZ4Lri43fkD7JclYlyLMKfRzNr2RIt4krGbZuJc68=";
+    hash = "sha256-LXzLFlHOLbGhMYAQwLTSmEpiETDeG+4uXY6Swlbnpqk=";
   };
 
   nativeBuildInputs = [
