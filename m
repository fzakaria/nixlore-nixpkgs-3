From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] vulkan-volk: 1.4.363.0 -> 1.4.370.0
Date: Wed, 16 Dec 2026 19:15:31 +0000
Message-ID: <603363.patch.e9e5e94b15e5@nixpkgs.nixlore.dev>
In-Reply-To: <603363@nixpkgs.nixlore.dev>
References: <603363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603363/commits/e9e5e94b15e50f73a1f9767ab462962beb746d21
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zeux/volk/compare/vulkan-sdk-1.4.363.0...vulkan-sdk-1.4.370.0
---
 pkgs/by-name/vu/vulkan-volk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-volk/package.nix b/pkgs/by-name/vu/vulkan-volk/package.nix
index d86ddc3f2a95..a243883d03f8 100644
--- a/pkgs/by-name/vu/vulkan-volk/package.nix
+++ b/pkgs/by-name/vu/vulkan-volk/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "volk";
-  version = "1.4.363.0";
+  version = "1.4.370.0";
 
   src = fetchFromGitHub {
     owner = "zeux";
     repo = "volk";
     rev = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-bewo8ZLkNrM9ja5QdXzfdcPaakKtDH0uV8TtGSTv/Q8=";
+    hash = "sha256-oZob3EsWOBfYx7HpBt4JAqqFRUGrgloCGzPzvtatygE=";
   };
 
   patches = [
