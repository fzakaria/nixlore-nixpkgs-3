From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwacom: 2.20.0 -> 2.20.1
Date: Mon, 14 Dec 2026 22:14:26 +0000
Message-ID: <602515.patch.e106dccf049e@nixpkgs.nixlore.dev>
In-Reply-To: <602515@nixpkgs.nixlore.dev>
References: <602515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602515/commits/e106dccf049ec886d9d94f87b82b7e873ec6e638
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/linuxwacom/libwacom/blob/libwacom-2.20.1/NEWS
---
 pkgs/by-name/li/libwacom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
index 3894cbb6256c..a5ab9ff611b3 100644
--- a/pkgs/by-name/li/libwacom/package.nix
+++ b/pkgs/by-name/li/libwacom/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libwacom";
-  version = "2.20.0";
+  version = "2.20.1";
 
   outputs = [
     "bin"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linuxwacom";
     repo = "libwacom";
     rev = "libwacom-${finalAttrs.version}";
-    hash = "sha256-avMZsTNxBp2slpbpJ0VmcS6nKUKfnWMcTqrcFdVgZmA=";
+    hash = "sha256-EI/Sm+YQRmusjzpeN17uxQ3DUSwyDQhn4sxuPbekl18=";
   };
 
   postPatch = ''
