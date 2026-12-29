From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnsbmp: 0.1.7 -> 0.1.8
Date: Tue, 29 Dec 2026 01:00:38 +0000
Message-ID: <608757.patch.5e0e5bec55ea@nixpkgs.nixlore.dev>
In-Reply-To: <608757@nixpkgs.nixlore.dev>
References: <608757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608757/commits/5e0e5bec55ea77f4f70b0ed82eec41ac2d60e757
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnsbmp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnsbmp/package.nix b/pkgs/by-name/li/libnsbmp/package.nix
index 4e25ccef1f05..b52308baef08 100644
--- a/pkgs/by-name/li/libnsbmp/package.nix
+++ b/pkgs/by-name/li/libnsbmp/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnsbmp";
-  version = "0.1.7";
+  version = "0.1.8";
 
   src = fetchurl {
     url = "https://download.netsurf-browser.org/libs/releases/libnsbmp-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-VAenaCoSK6qqWhW1BSkOLTffVME8Xt70sJ0SyGLYIpM=";
+    hash = "sha256-nwJMjOiDlY0cfGuxdimNUQcyW71q5MJ1Tuh+jQYZuQU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
