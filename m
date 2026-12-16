From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] vulkan-headers: 1.4.363.0 -> 1.4.370.0
Date: Wed, 16 Dec 2026 19:15:24 +0000
Message-ID: <603363.patch.846714e34a3a@nixpkgs.nixlore.dev>
In-Reply-To: <603363@nixpkgs.nixlore.dev>
References: <603363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603363/commits/846714e34a3aae8e204f5b1daa673de3851fcf3a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/Vulkan-Headers/compare/vulkan-sdk-1.4.363.0...vulkan-sdk-1.4.370.0
---
 pkgs/by-name/vu/vulkan-headers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-headers/package.nix b/pkgs/by-name/vu/vulkan-headers/package.nix
index cb8de7a74689..8af2b461f136 100644
--- a/pkgs/by-name/vu/vulkan-headers/package.nix
+++ b/pkgs/by-name/vu/vulkan-headers/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vulkan-headers";
-  version = "1.4.363.0";
+  version = "1.4.370.0";
 
   # Adding `ninja` here to enable Ninja backend. Otherwise on gcc-14 or
   # later the build fails as:
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "KhronosGroup";
     repo = "Vulkan-Headers";
     tag = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-E/SBlMW1oUeUT0MtWzQp0k+OSZLc9ho7g+1oTd7z7+Y=";
+    hash = "sha256-TSuaPO0mOFKH3CsXvLXvQLEL9bK8yF5yy3RRyqdnS6E=";
   };
 
   passthru.updateScript = ./update.sh;
