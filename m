From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.hcl: 0.117.0 -> 0.118.0
Date: Sun, 27 Dec 2026 11:10:04 +0000
Message-ID: <608003.patch.b9aa4ce3ae87@nixpkgs.nixlore.dev>
In-Reply-To: <608003@nixpkgs.nixlore.dev>
References: <608003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608003/commits/b9aa4ce3ae87e8558de8da66c495d47f5a1f5cf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/hcl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/hcl/package.nix b/pkgs/by-name/nu/nushell/plugins/hcl/package.nix
index 75f9898dfc2c..121fb70b5f16 100644
--- a/pkgs/by-name/nu/nushell/plugins/hcl/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/hcl/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_hcl";
-  version = "0.117.0";
+  version = "0.118.0";
 
   src = fetchFromGitHub {
     owner = "Yethal";
     repo = "nu_plugin_hcl";
     tag = finalAttrs.version;
-    hash = "sha256-GX/wb2myIncsMaxY4AukcIcSgBzz4AdsVRUEUe6sTsk=";
+    hash = "sha256-xg6r19vjRXlSkwVS7wg9Xuirrh/Ua5JDfpC8otVAU5s=";
   };
 
-  cargoHash = "sha256-rEBIwDFjUQgYM8atITb5Rf0ttXHpY4Yfqjj7DfKK27A=";
+  cargoHash = "sha256-G61rojE0ESEvEKwXFJtdELB5mEHt6G69RHpcwpdhWEo=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
 
