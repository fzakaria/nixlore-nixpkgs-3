From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdq: 0.10.0 -> 0.11.0
Date: Thu, 31 Dec 2026 19:34:22 +0000
Message-ID: <609930.patch.600beeca7e23@nixpkgs.nixlore.dev>
In-Reply-To: <609930@nixpkgs.nixlore.dev>
References: <609930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609930/commits/600beeca7e23e5bdc04bbbb5ab16cc6b20907619
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdq/package.nix b/pkgs/by-name/md/mdq/package.nix
index 2886191d740c..b421787cf0b5 100644
--- a/pkgs/by-name/md/mdq/package.nix
+++ b/pkgs/by-name/md/mdq/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdq";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "yshavit";
     repo = "mdq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3WIw0n7fRJqOYpkdLh949JpbKKGUVcnnc+On2aWBXTE=";
+    hash = "sha256-75ZJf4tHxvIRAzlLdfsdgoQGtDBW/KkjgwPs9lHgrr8=";
   };
 
-  cargoHash = "sha256-3HXPN0E4HRMVtHZbmmUO+2bPd2C8rTjTVHGcFPM2OFY=";
+  cargoHash = "sha256-Hd9uKg/RtyaL6R6L/eUXSfrjmPITgcDDLMD/bDzFO7o=";
 
   passthru.updateScript = nix-update-script { };
 
