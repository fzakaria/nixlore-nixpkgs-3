From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n98-magerun2: 10.2.0 -> 10.3.0
Date: Sun, 27 Dec 2026 00:06:16 +0000
Message-ID: <607822.patch.c03da3c6d95a@nixpkgs.nixlore.dev>
In-Reply-To: <607822@nixpkgs.nixlore.dev>
References: <607822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607822/commits/c03da3c6d95a3af1fa4fd1a3857748189b4bf41f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 129b48d09061d29bb1fdf68dcce63f6b9e5d3bee)
---
 pkgs/by-name/n9/n98-magerun2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n9/n98-magerun2/package.nix b/pkgs/by-name/n9/n98-magerun2/package.nix
index cb5be428f528..24e83fd19b60 100644
--- a/pkgs/by-name/n9/n98-magerun2/package.nix
+++ b/pkgs/by-name/n9/n98-magerun2/package.nix
@@ -8,16 +8,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "n98-magerun2";
-  version = "10.2.0";
+  version = "10.3.0";
 
   src = fetchFromGitHub {
     owner = "netz98";
     repo = "n98-magerun2";
     tag = finalAttrs.version;
-    hash = "sha256-hjNMzqA7WAc12nD4xzyFGVu+h+SOXObh8hmsPUknE2g=";
+    hash = "sha256-uDg7JIJCCoT1vm6Wgjrim12vY/CVq2yTxJAJ29ue8aY=";
   };
 
-  vendorHash = "sha256-vZZO6fVBgYcRBDPIC5zJ2vwKpeQ7ULzPP1Hil0nWiDA=";
+  vendorHash = "sha256-ljUXctbxuX6Eqw+4QUPxXgeazAsODTZq8H+jgkte1uA=";
 
   postInstall = ''
     rm $out/share/php/n98-magerun2/vendor/rmccue/requests/certificates/cacert.pem
