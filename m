From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotofetch: 0.2.23 -> 0.2.24
Date: Tue, 22 Dec 2026 22:49:54 +0000
Message-ID: <606184.patch.647c3b60c763@nixpkgs.nixlore.dev>
In-Reply-To: <606184@nixpkgs.nixlore.dev>
References: <606184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606184/commits/647c3b60c7637bce79563321c5052d67115431ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotofetch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kotofetch/package.nix b/pkgs/by-name/ko/kotofetch/package.nix
index ffa1d0e151d5..3bbe92f54323 100644
--- a/pkgs/by-name/ko/kotofetch/package.nix
+++ b/pkgs/by-name/ko/kotofetch/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kotofetch";
-  version = "0.2.23";
+  version = "0.2.24";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "hxpe-dev";
     repo = "kotofetch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mW0oMrmDUn8qsCCu870z6zS3szGVyCU4wnSytH6DkUE=";
+    hash = "sha256-hPiNb4T0D1wJymgIvqqbFCmTnvy5V062e96bLTO0/qg=";
   };
 
-  cargoHash = "sha256-g5SLS6PpcRNm1zcHkX8pvqk7s2yQ+zUAjp4CSCq/U/o=";
+  cargoHash = "sha256-D+xZD0xZnwFOCcTkw4T+ZKsYGwaQHzUkhNncrvPyytM=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
