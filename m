From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tarpaulin: 0.37.6 -> 0.38.1
Date: Tue, 15 Dec 2026 08:32:29 +0000
Message-ID: <602685.patch.aeea8ce8ddbb@nixpkgs.nixlore.dev>
In-Reply-To: <602685@nixpkgs.nixlore.dev>
References: <602685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602685/commits/aeea8ce8ddbbfcd1441561425e7fb21cc85a4f64
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f67f15a26a55f4e144a62ed3424824dd010b04e)
---
 pkgs/by-name/ca/cargo-tarpaulin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tarpaulin/package.nix b/pkgs/by-name/ca/cargo-tarpaulin/package.nix
index b4a615fc1540..5f06e3514a48 100644
--- a/pkgs/by-name/ca/cargo-tarpaulin/package.nix
+++ b/pkgs/by-name/ca/cargo-tarpaulin/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-tarpaulin";
-  version = "0.37.6";
+  version = "0.38.1";
 
   src = fetchFromGitHub {
     owner = "xd009642";
     repo = "tarpaulin";
     tag = finalAttrs.version;
-    hash = "sha256-Op4ilkhdGibjO0uxSV0t0XfdVTFg06Q+mQOUsCQ4eHI=";
+    hash = "sha256-TXiH9ggMpTKe+b0dql0ziQED+hNoa6QBFE/UsgwS0LI=";
   };
 
-  cargoHash = "sha256-B/S0ehM4Kwd+P68ZPP8ElFCElbG29J3nahPkestjzEY=";
+  cargoHash = "sha256-I6HS3oYiqY23xM8B1IXgYTS8jd9BP3ClhTrNxL3BdXc=";
 
   nativeBuildInputs = [
     pkg-config
