From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] spirv-headers: 1.4.363.0 -> 1.4.370.0
Date: Wed, 16 Dec 2026 19:15:32 +0000
Message-ID: <603363.patch.78c7731ff480@nixpkgs.nixlore.dev>
In-Reply-To: <603363@nixpkgs.nixlore.dev>
References: <603363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603363/commits/78c7731ff480a588a3d6029f1d8c95c4cba21c16
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/SPIRV-Headers/compare/vulkan-sdk-1.4.363.0...vulkan-sdk-1.4.370.0
---
 pkgs/by-name/sp/spirv-headers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-headers/package.nix b/pkgs/by-name/sp/spirv-headers/package.nix
index f45206739098..4f7327cc1c94 100644
--- a/pkgs/by-name/sp/spirv-headers/package.nix
+++ b/pkgs/by-name/sp/spirv-headers/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spirv-headers";
-  version = "1.4.363.0";
+  version = "1.4.370.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
     tag = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-PTD3GxQnENDngl6bf9YCmCVmvRgdBZczBosFCOCYEXU=";
+    hash = "sha256-AH5QBePLpAaGarK1U8asI/MNkiNeNeJLb+0SEQVGvmE=";
   };
 
   nativeBuildInputs = [ cmake ];
