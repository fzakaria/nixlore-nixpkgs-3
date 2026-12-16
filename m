From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] vulkan-extension-layer: 1.4.363.0 -> 1.4.370.0
Date: Wed, 16 Dec 2026 19:15:29 +0000
Message-ID: <603363.patch.6d0d557ab6b0@nixpkgs.nixlore.dev>
In-Reply-To: <603363@nixpkgs.nixlore.dev>
References: <603363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603363/commits/6d0d557ab6b09131774f1e8b82ccdca3f24de33c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/Vulkan-ExtensionLayer/compare/vulkan-sdk-1.4.363.0...vulkan-sdk-1.4.370.0
---
 pkgs/by-name/vu/vulkan-extension-layer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-extension-layer/package.nix b/pkgs/by-name/vu/vulkan-extension-layer/package.nix
index 52a1a2d318e9..ceec4ca6b470 100644
--- a/pkgs/by-name/vu/vulkan-extension-layer/package.nix
+++ b/pkgs/by-name/vu/vulkan-extension-layer/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-extension-layer";
-  version = "1.4.363.0";
+  version = "1.4.370.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-ExtensionLayer";
     rev = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-m32p7l+uHsXTHySV4ycBBdWONfceZZHtkcAcjDk4MtA=";
+    hash = "sha256-J2/dpLdeSOTz8hGRJzPKhUIqdrUguDh1d1axh69lRrM=";
   };
 
   nativeBuildInputs = [
