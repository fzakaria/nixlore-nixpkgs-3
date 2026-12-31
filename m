From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taproot-assets: 0.8.9 -> 0.9.2
Date: Thu, 31 Dec 2026 10:06:06 +0000
Message-ID: <609767.patch.3352d40e0234@nixpkgs.nixlore.dev>
In-Reply-To: <609767@nixpkgs.nixlore.dev>
References: <609767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609767/commits/3352d40e0234f1799adf284ac1240c36f3dc5042
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231100606.obHPrnXO3uwYHqOEBJvd89dBWZj9vaZAyI0M3B7wdpg@z>

---
 pkgs/by-name/ta/taproot-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/taproot-assets/package.nix b/pkgs/by-name/ta/taproot-assets/package.nix
index 911546bcf472..36b097743718 100644
--- a/pkgs/by-name/ta/taproot-assets/package.nix
+++ b/pkgs/by-name/ta/taproot-assets/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "taproot-assets";
-  version = "0.8.9";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "taproot-assets";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QvB8Rgtw65LpqXPemATaBWFVG7SVSKohLWFCwa3kOss=";
+    hash = "sha256-ZOsgjZV0l+0fPFef7PEUDQUICyKd4PePdiDwfgTxep8=";
   };
 
-  vendorHash = "sha256-9J17oPH0K1tmhYVDE3dUBje0A5/lz9vDwawW8WrLQK8=";
+  vendorHash = "sha256-TEnaL0yo3lgZcylr95E4HGoUjpK2mNh64B4OaAjDMG0=";
 
   subPackages = [
     "cmd/tapcli"
