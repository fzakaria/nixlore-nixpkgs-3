From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-tui: 1.6.1 -> 1.6.2
Date: Thu, 17 Dec 2026 15:23:09 +0000
Message-ID: <603814.patch.6bfc50709781@nixpkgs.nixlore.dev>
In-Reply-To: <603814@nixpkgs.nixlore.dev>
References: <603814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603814/commits/6bfc507097816b593b928814947faf616d3e5a14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
index 28eff1f0e389..f364328bc3ad 100644
--- a/pkgs/by-name/je/jellyfin-tui/package.nix
+++ b/pkgs/by-name/je/jellyfin-tui/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jellyfin-tui";
-  version = "1.6.1";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "dhonus";
     repo = "jellyfin-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EHlK2K22xXyNDOKKFdZ/yuACq0ozsNGBAs69/DkINWo=";
+    hash = "sha256-eIyji92B1o/kIrtNvipjpCJ28fDVMHvOEbcKEiILge4=";
   };
 
-  cargoHash = "sha256-uuQhEOQs5FIKF8c4EAkEHN95/xjRwUR+F7o4FFgmVq0=";
+  cargoHash = "sha256-iIC7lzee8x807Wewj53rObD63GeS6fa5w4P5WL5nJ4I=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
