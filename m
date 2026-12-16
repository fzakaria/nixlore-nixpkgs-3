From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-extension-layer: 1.4.363.0 -> 1.4.370
Date: Wed, 16 Dec 2026 07:47:36 +0000
Message-ID: <603096.patch.48d3f80a326f@nixpkgs.nixlore.dev>
In-Reply-To: <603096@nixpkgs.nixlore.dev>
References: <603096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603096/commits/48d3f80a326f8158dbf1a9b982f2de03e7b1241f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-extension-layer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-extension-layer/package.nix b/pkgs/by-name/vu/vulkan-extension-layer/package.nix
index 52a1a2d318e9..aa1e5a2cdb59 100644
--- a/pkgs/by-name/vu/vulkan-extension-layer/package.nix
+++ b/pkgs/by-name/vu/vulkan-extension-layer/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-extension-layer";
-  version = "1.4.363.0";
+  version = "1.4.370";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-ExtensionLayer";
     rev = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-m32p7l+uHsXTHySV4ycBBdWONfceZZHtkcAcjDk4MtA=";
+    hash = "sha256-J2/dpLdeSOTz8hGRJzPKhUIqdrUguDh1d1axh69lRrM=";
   };
 
   nativeBuildInputs = [
