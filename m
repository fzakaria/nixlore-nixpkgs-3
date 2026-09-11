From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbde: 20240502 -> 20261227
Date: Fri, 11 Sep 2026 15:04:54 +0000
Message-ID: <562319.patch.4abc835c2c8e@nixpkgs.nixlore.dev>
In-Reply-To: <562319@nixpkgs.nixlore.dev>
References: <562319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562319/commits/4abc835c2c8e28979194ec3e46a78353df863704
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbde/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libbde/package.nix b/pkgs/by-name/li/libbde/package.nix
index 337e276d271c..51a40624c345 100644
--- a/pkgs/by-name/li/libbde/package.nix
+++ b/pkgs/by-name/li/libbde/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libbde";
-  version = "20240502";
+  version = "20261227";
 
   src = fetchurl {
     url = "https://github.com/libyal/libbde/releases/download/${finalAttrs.version}/libbde-alpha-${finalAttrs.version}.tar.gz";
-    hash = "sha256-La6rzBOfyBIXDn78vXb8GUt8jgQkzsqM38kRZ7t3Fp0=";
+    hash = "sha256-x2YxrG5Ffd75eCkmkAHwJRIdNEfrZNrsv2Uoxocid54=";
   };
 
   nativeBuildInputs = [ pkg-config ];
