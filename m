From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] n98-magerun2: 10.2.0 -> 10.3.0
Date: Fri, 18 Dec 2026 23:03:03 +0000
Message-ID: <604439.patch.2e4a55f8563a@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/2e4a55f8563a0b28dcb695d8452da8bfd27aa27c
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
