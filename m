From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] pix: 3.4.14 -> 3.4.15
Date: Mon, 21 Dec 2026 21:34:30 +0000
Message-ID: <605724.patch.dc8f748eb961@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/dc8f748eb9619b3eee5a22447a0210386351f876
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/pix/compare/3.4.14...3.4.15
---
 pkgs/by-name/pi/pix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pix/package.nix b/pkgs/by-name/pi/pix/package.nix
index e1e190edc8c3..d8aabb9fdf6e 100644
--- a/pkgs/by-name/pi/pix/package.nix
+++ b/pkgs/by-name/pi/pix/package.nix
@@ -35,13 +35,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pix";
-  version = "3.4.14";
+  version = "3.4.15";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "pix";
     rev = finalAttrs.version;
-    hash = "sha256-9KFn8z4P3Z465LXS4YUXqvrILi/hBvNmHVJBIdiZPvs=";
+    hash = "sha256-kCZCjD3B37sBwsPvtWr583KgdNTE2+y4xN08bU9XGpY=";
   };
 
   nativeBuildInputs = [
