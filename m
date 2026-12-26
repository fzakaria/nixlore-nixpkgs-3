From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-zigbuild: 0.25.0 -> 0.25.1
Date: Sat, 26 Dec 2026 04:12:41 +0000
Message-ID: <607503.patch.9c9c272d8929@nixpkgs.nixlore.dev>
In-Reply-To: <607503@nixpkgs.nixlore.dev>
References: <607503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607503/commits/9c9c272d892988c6691ed4290fb34c09f4cd7009
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-zigbuild/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-zigbuild/package.nix b/pkgs/by-name/ca/cargo-zigbuild/package.nix
index 11bd7682b537..e1ad353bbf47 100644
--- a/pkgs/by-name/ca/cargo-zigbuild/package.nix
+++ b/pkgs/by-name/ca/cargo-zigbuild/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-zigbuild";
-  version = "0.25.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "rust-cross";
     repo = "cargo-zigbuild";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cD7Iik4mgZyFG8Q2pj2ZGEqNlyx2DiohEd4+nwqLJxs=";
+    hash = "sha256-AlNU7Jq2bdNLNibDX5jEFE/FCwIsl2iLaMoMubtA8So=";
   };
 
-  cargoHash = "sha256-Dm02OyrNEfmCMtcHSvhZEWSFi1pMtkgncaB31S27xQA=";
+  cargoHash = "sha256-kjU1fVStNd6Rghwb+AmgFk7Xj4YrdEE1COR4xLbTDZY=";
 
   nativeBuildInputs = [ makeWrapper ];
 
