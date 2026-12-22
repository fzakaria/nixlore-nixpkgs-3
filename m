From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cardwire: 0.12.3 -> 0.12.5
Date: Tue, 22 Dec 2026 07:33:06 +0000
Message-ID: <605892.patch.5177d537a9f9@nixpkgs.nixlore.dev>
In-Reply-To: <605892@nixpkgs.nixlore.dev>
References: <605892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605892/commits/5177d537a9f9a442a8ca44e2983096e9f9c22fe7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardwire/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
index 65ba3f1642e5..b9658bde0a79 100644
--- a/pkgs/by-name/ca/cardwire/package.nix
+++ b/pkgs/by-name/ca/cardwire/package.nix
@@ -23,7 +23,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cardwire";
-  version = "0.12.3";
+  version = "0.12.5";
 
   __structuredAttrs = true;
 
@@ -31,9 +31,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "opengamingcollective";
     repo = "cardwire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nnalCEh0QdGigyd/BXWdomMnYBmR2BAKwYPuRtAEXVg=";
+    hash = "sha256-Tpqy8QHBtjN0FKAM7L+UB8xDqAuneSVm37jxL6ikaU4=";
   };
-  cargoHash = "sha256-IVA7FQyd5fSWbmremgZUfnRCPB0khtA+CWPFiePjJ04=";
+  cargoHash = "sha256-FUMgG2glIdr07nBPZGhyWz8T9yWmAr9IqS730uyMJi0=";
 
   postPatch = ''
     # Workaround to build cardwire-ebpf, when RUSTC_BOOTSTRAP is set to 1
