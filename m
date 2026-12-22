From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] havn: 0.3.11 -> 0.3.12
Date: Tue, 22 Dec 2026 00:23:01 +0000
Message-ID: <605780.patch.de470839088f@nixpkgs.nixlore.dev>
In-Reply-To: <605780@nixpkgs.nixlore.dev>
References: <605780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605780/commits/de470839088f5aa171fc8280f2db715e4526612f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/havn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/havn/package.nix b/pkgs/by-name/ha/havn/package.nix
index 091638718df0..0ef3683c1da6 100644
--- a/pkgs/by-name/ha/havn/package.nix
+++ b/pkgs/by-name/ha/havn/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "havn";
-  version = "0.3.11";
+  version = "0.3.12";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mrjackwills";
     repo = "havn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LOt1PsvzfD7nGIy/Ol+jr2zS2tOUzVJCd/UpvfX6esc=";
+    hash = "sha256-XFkWSwGMi+9PyCCoblkW80+lq7x0rP+4LrDK/fZ/keA=";
   };
 
-  cargoHash = "sha256-TmrL47Z4KYvq63FWGXNOspiKtmn2b3EwsBHsbeX3uqc=";
+  cargoHash = "sha256-FfiPK5rhLahWlcx66OuhhygdowiltOx1FZ7V/3+V2dw=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
