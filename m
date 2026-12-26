From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-tarpaulin: 0.38.1 -> 0.39.0
Date: Sat, 26 Dec 2026 04:14:14 +0000
Message-ID: <607506.patch.ba94ae70ac13@nixpkgs.nixlore.dev>
In-Reply-To: <607506@nixpkgs.nixlore.dev>
References: <607506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607506/commits/ba94ae70ac13621f81e019fc35ee1d9300d8f4d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-tarpaulin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-tarpaulin/package.nix b/pkgs/by-name/ca/cargo-tarpaulin/package.nix
index 5f06e3514a48..f65c14849587 100644
--- a/pkgs/by-name/ca/cargo-tarpaulin/package.nix
+++ b/pkgs/by-name/ca/cargo-tarpaulin/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-tarpaulin";
-  version = "0.38.1";
+  version = "0.39.0";
 
   src = fetchFromGitHub {
     owner = "xd009642";
     repo = "tarpaulin";
     tag = finalAttrs.version;
-    hash = "sha256-TXiH9ggMpTKe+b0dql0ziQED+hNoa6QBFE/UsgwS0LI=";
+    hash = "sha256-o8eLn3268cqzSVT/I6AJrblC+qUDVsyyyx7hrqnscoc=";
   };
 
-  cargoHash = "sha256-I6HS3oYiqY23xM8B1IXgYTS8jd9BP3ClhTrNxL3BdXc=";
+  cargoHash = "sha256-AK/12e4AzoFOmRL8+w7QlGzf64Vet1B8Lf4sZQDh2TQ=";
 
   nativeBuildInputs = [
     pkg-config
