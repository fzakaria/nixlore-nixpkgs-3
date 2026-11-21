From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] xdg-desktop-portal-umbriel: 1.0.0 -> 1.1.0
Date: Sat, 21 Nov 2026 12:32:55 +0000
Message-ID: <591265.patch.0377e4be5f78@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/0377e4be5f78c54a4f7746fa1954395ba3b437b9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/noctalia-dev/xdg-desktop-portal-umbriel/releases/tag/v1.1.0
---
 pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
index 5c42bb401a0e..85f9c20e5b1d 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-umbriel/package.nix
@@ -31,7 +31,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-umbriel";
-  version = "1.0.0";
+  version = "1.1.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "noctalia-dev";
     repo = "xdg-desktop-portal-umbriel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j74BuybejIxsnURWtjN0Ja6hZTaa3dRNfVlPfgvVl0g=";
+    hash = "sha256-fjZHuFWqEYe0ZxqZ+L/wP+nWKnvlpijvjmOw/y0ap7E=";
   };
 
   nativeBuildInputs = [
