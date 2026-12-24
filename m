From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpciaccess: 0.19 -> 0.19.1
Date: Thu, 24 Dec 2026 07:44:48 +0000
Message-ID: <606808.patch.0efd5f168a67@nixpkgs.nixlore.dev>
In-Reply-To: <606808@nixpkgs.nixlore.dev>
References: <606808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606808/commits/0efd5f168a672c01ff4f3cc64e0b0e1e8da92846
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpciaccess/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpciaccess/package.nix b/pkgs/by-name/li/libpciaccess/package.nix
index 8b41c2c172b5..9052e666f3f7 100644
--- a/pkgs/by-name/li/libpciaccess/package.nix
+++ b/pkgs/by-name/li/libpciaccess/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpciaccess";
-  version = "0.19";
+  version = "0.19.1";
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libpciaccess-${finalAttrs.version}.tar.xz";
-    hash = "sha256-PFWqhsguVKTjEJeG8EY1MNU7NrbRz9FGFkVPmF3SqkM=";
+    hash = "sha256-T+V3ykm8AZpqfSJQzhfBub5Q2OMDWVndUfjCz5AOvkk=";
   };
 
   strictDeps = true;
