From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer-unwrapped: 2026-12-21 -> 2026-12-28
Date: Fri, 01 Jan 2027 04:05:43 +0000
Message-ID: <610042.patch.2deed1918bf3@nixpkgs.nixlore.dev>
In-Reply-To: <610042@nixpkgs.nixlore.dev>
References: <610042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610042/commits/2deed1918bf3cd567bce081483ad8c4c2bef6020
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
index cce6bbc8a8ab..62e9a2e54971 100644
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-analyzer-unwrapped";
-  version = "2026-12-21";
+  version = "2026-12-28";
 
   cargoHash = "sha256-UBJ9hmIRBAl7o7eS05x1GDvKZ6u2hAIcmVJIePYyxD4=";
 
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rust-lang";
     repo = "rust-analyzer";
     rev = finalAttrs.version;
-    hash = "sha256-skLD7QK2YmoUpxTv3sLDC2NVgENq4anMEcbAuTG1640=";
+    hash = "sha256-q/tzVdThSqY/Y/EtNFduCMGMtP0Oeq9SF2UPrvR9PGA=";
   };
 
   cargoBuildFlags = [
