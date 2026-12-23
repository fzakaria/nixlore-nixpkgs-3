From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-reader: 0-unstable-2026-11-24 -> 0-unstable-2026-12-22
Date: Wed, 23 Dec 2026 03:11:42 +0000
Message-ID: <606252.patch.fdcc715afeb5@nixpkgs.nixlore.dev>
In-Reply-To: <606252@nixpkgs.nixlore.dev>
References: <606252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606252/commits/fdcc715afeb5b792afef99e5433d55207e110c32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-reader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-reader/package.nix b/pkgs/by-name/co/cosmic-reader/package.nix
index b27ba2d8621f..f4e9e319c0e4 100644
--- a/pkgs/by-name/co/cosmic-reader/package.nix
+++ b/pkgs/by-name/co/cosmic-reader/package.nix
@@ -19,13 +19,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-reader";
-  version = "0-unstable-2026-11-24";
+  version = "0-unstable-2026-12-22";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-reader";
-    rev = "34e36871d628cb35db7dcf89d6066593c2568382";
-    hash = "sha256-vKEs0Is2GcLMbLEXeopX1GNJj1waDIjtXksZZh3+3AQ=";
+    rev = "8ce9c836f1c042e30efd56bc8abb88f3b2058a47";
+    hash = "sha256-deDbyDDDEDWb2JzjfLl9aPoaIaoUSH6dZY5tAJ9slec=";
   };
 
   cargoHash = "sha256-DPGpGWzAgdpHp3qzksLtLnfqk+DJsaukdT2ekFFiGaM=";
