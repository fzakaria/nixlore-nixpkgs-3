From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-volk: 1.4.363.0 -> 1.4.370.0
Date: Wed, 16 Dec 2026 14:41:08 +0000
Message-ID: <603223.patch.5abe32bf79b9@nixpkgs.nixlore.dev>
In-Reply-To: <603223@nixpkgs.nixlore.dev>
References: <603223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603223/commits/5abe32bf79b993d453e673425b0b783555efb4e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216144108.k9J8X5NHexE5q6S__jUqreYS_MgfE0jfJCUrF4X3hXA@z>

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
