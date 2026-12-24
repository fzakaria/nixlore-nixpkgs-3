From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libkazv: 0.8.0 -> 1.0.0
Date: Thu, 24 Dec 2026 08:19:39 +0000
Message-ID: <606814.patch.93add4f46471@nixpkgs.nixlore.dev>
In-Reply-To: <606814@nixpkgs.nixlore.dev>
References: <606814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606814/commits/93add4f46471b865a9ad9af9bc277d4bf00cf5c9
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkazv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libkazv/package.nix b/pkgs/by-name/li/libkazv/package.nix
index 80deb93ca028..038ec512c6a0 100644
--- a/pkgs/by-name/li/libkazv/package.nix
+++ b/pkgs/by-name/li/libkazv/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libkazv";
-  version = "0.8.0";
+  version = "1.0.0";
 
   # Heavily mirrored. Click "Clone" at https://iron.lily-is.land/diffusion/L/ to see all mirrors
   src = fetchgit {
     url = "https://iron.lily-is.land/diffusion/L/libkazv.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rXQLbYPmD9UH0iXXqrAQSPF3KgIvjEyZ/97Q+/tl9Ec=";
+    hash = "sha256-8IDJ//EbHKjzOfW09MNwhYbZcUDb8ENJanhy/csYtLA=";
   };
 
   nativeBuildInputs = [
