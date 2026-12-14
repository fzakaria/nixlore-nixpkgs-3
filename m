From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maestro: 2.13.0 -> 2.14.0
Date: Mon, 14 Dec 2026 09:42:35 +0000
Message-ID: <602252.patch.1b83e37574af@nixpkgs.nixlore.dev>
In-Reply-To: <602252@nixpkgs.nixlore.dev>
References: <602252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602252/commits/1b83e37574af0f89b32b6f137460a546c7cd6080
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maestro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maestro/package.nix b/pkgs/by-name/ma/maestro/package.nix
index c74f8c5d393e..e72dde3c6a9a 100644
--- a/pkgs/by-name/ma/maestro/package.nix
+++ b/pkgs/by-name/ma/maestro/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "maestro";
-  version = "2.13.0";
+  version = "2.14.0";
 
   src = fetchurl {
     url = "https://github.com/mobile-dev-inc/maestro/releases/download/cli-${finalAttrs.version}/maestro.zip";
-    hash = "sha256-zMU2Z57TXjqEt+nlw2TyNxIEwpH7Mx/sjADj5Jbdpf8=";
+    hash = "sha256-jsTUW1fY/hyrrFBj+6k/6LrdGwdooBkYviwZKyi5ZQA=";
   };
 
   dontUnpack = true;
