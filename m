From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] lens: 2026.11.261430 -> 2026.12.180832
Date: Sat, 21 Nov 2026 12:31:42 +0000
Message-ID: <591265.patch.bb938bdc6d54@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/bb938bdc6d54b496a088c6a33a82fe7f299ff1ea
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lens/package.nix b/pkgs/by-name/le/lens/package.nix
index 8df533e6c74b..e539d41af734 100644
--- a/pkgs/by-name/le/lens/package.nix
+++ b/pkgs/by-name/le/lens/package.nix
@@ -8,16 +8,16 @@
 let
 
   pname = "lens-desktop";
-  version = "2026.11.261430";
+  version = "2026.12.180832";
 
   sources = {
     x86_64-linux = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest.x86_64.AppImage";
-      hash = "sha512-n9RUlYffMKDjZrIGjBsru4/+LFgp/bVi9tVWnYl0/mS6YGYLNaPGAZi0GYZeNxaji7PmRi2fLwWetzQ5KTKa8g==";
+      hash = "sha512-d8URNpx58VhBEKe8O2kqG5d+/o6/RxMd3vIIvGuqkbVRTgGO3USIcfwcPtWverNA3elFiJtJ5ARL/v3xWgO5sw==";
     };
     aarch64-darwin = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest-arm64.dmg";
-      hash = "sha512-MSNWiCfmdRZz8o6rSz5PsS6IgfBdvyyRn/aOEBVx2ZZBEZ3SUsQaICp9BfdKYQieWudEy72AShUSNugOmYjwaA==";
+      hash = "sha512-0lD60BX5xfDLDjUVcj7yoBdfx2W3Xba7fTxa6IFrUXdEBIoFQfiCmnGkJaougp3qHzR5cSELQDZmbQNAElgOIg==";
     };
   };
 
