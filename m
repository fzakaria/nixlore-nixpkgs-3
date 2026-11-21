From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] rust-analyzer-unwrapped: 2026-12-07 -> 2026-12-14
Date: Sat, 21 Nov 2026 12:32:52 +0000
Message-ID: <591265.patch.41a24903a6ad@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/41a24903a6add05e73847f41c410a9573c939f77
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
index 66e4f33c4b65..dcc0d37af583 100644
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
@@ -15,15 +15,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-analyzer-unwrapped";
-  version = "2026-12-07";
+  version = "2026-12-14";
 
-  cargoHash = "sha256-fNsGx1llOkvN7ojjNwoCSpCTDGt0zr3JGYUZEETQrZk=";
+  cargoHash = "sha256-dlKrCvX0BVwY0LonYoKQVJf7p0BCHLdQdOsmIpdeahU=";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rust-analyzer";
     rev = finalAttrs.version;
-    hash = "sha256-fNGYi66o5X8i9zzaIiTPjlUW5mekpgVaQsP/JjhEMxU=";
+    hash = "sha256-qQ9AgsSQTbAjZoMswLVI6NJkX8BhGL7+cxvUCBKeKvg=";
   };
 
   cargoBuildFlags = [
