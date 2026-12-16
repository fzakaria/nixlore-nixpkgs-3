From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-typify: 0.10.2 -> 0.11.0
Date: Wed, 16 Dec 2026 18:08:38 +0000
Message-ID: <603315.patch.2e179edf9754@nixpkgs.nixlore.dev>
In-Reply-To: <603315@nixpkgs.nixlore.dev>
References: <603315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603315/commits/2e179edf97542feb45a3bfba60d9fbc6d64ed1bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-typify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-typify/package.nix b/pkgs/by-name/ca/cargo-typify/package.nix
index e46ddfabd2c7..628bbfe7a2a9 100644
--- a/pkgs/by-name/ca/cargo-typify/package.nix
+++ b/pkgs/by-name/ca/cargo-typify/package.nix
@@ -11,16 +11,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cargo-typify";
-  version = "0.10.2";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "oxidecomputer";
     repo = "typify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9acXyFXlTktL1BfrpqKvtw3DbwFjCh62HdniWff+ssU=";
+    hash = "sha256-ABdxRXJ5y3LMIS8cBn1vmVBLF0apR2y029fqp6C5+aI=";
   };
 
-  cargoHash = "sha256-fIF3bbw7TOUAroTzhA/3qH4hfgiiPdW9Mk1Bucm/M3o=";
+  cargoHash = "sha256-HORZQ8ye/Svd1tduBYm/xTBC6Jtf1vMetFEv4rU1lwM=";
 
   nativeBuildInputs = [
     rustfmt
