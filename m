From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer-unwrapped: 2026-12-14 -> 2026-12-21
Date: Tue, 22 Dec 2026 21:48:52 +0000
Message-ID: <606164.patch.b92ef14897e2@nixpkgs.nixlore.dev>
In-Reply-To: <606164@nixpkgs.nixlore.dev>
References: <606164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606164/commits/b92ef14897e2fd90b5d8f3d3356acd2bf85ac825
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/rust-lang/rust-analyzer/releases/tag/2026-12-21
---
 pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
index dcc0d37af583..cce6bbc8a8ab 100644
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
@@ -15,15 +15,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-analyzer-unwrapped";
-  version = "2026-12-14";
+  version = "2026-12-21";
 
-  cargoHash = "sha256-dlKrCvX0BVwY0LonYoKQVJf7p0BCHLdQdOsmIpdeahU=";
+  cargoHash = "sha256-UBJ9hmIRBAl7o7eS05x1GDvKZ6u2hAIcmVJIePYyxD4=";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rust-analyzer";
     rev = finalAttrs.version;
-    hash = "sha256-qQ9AgsSQTbAjZoMswLVI6NJkX8BhGL7+cxvUCBKeKvg=";
+    hash = "sha256-skLD7QK2YmoUpxTv3sLDC2NVgENq4anMEcbAuTG1640=";
   };
 
   cargoBuildFlags = [
