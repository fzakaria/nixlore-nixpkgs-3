From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-update: 22.1.6 -> 22.1.7
Date: Wed, 16 Dec 2026 09:08:37 +0000
Message-ID: <603116.patch.698629137315@nixpkgs.nixlore.dev>
In-Reply-To: <603116@nixpkgs.nixlore.dev>
References: <603116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603116/commits/6986291373152c9efd90f727ed992290398986e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216090837.SBCBapJbE6cB5iM2QJkYR3ys8JcNuEZUqDhOl46em28@z>

---
 pkgs/by-name/ca/cargo-update/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-update/package.nix b/pkgs/by-name/ca/cargo-update/package.nix
index 5639d7749ac6..3683b7e3110c 100644
--- a/pkgs/by-name/ca/cargo-update/package.nix
+++ b/pkgs/by-name/ca/cargo-update/package.nix
@@ -16,14 +16,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-update";
-  version = "22.1.6";
+  version = "22.1.7";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-lLjCWMSB3snlQ3YZuNiJkpbXEyP8tdF/J5B7/dljRr4=";
+    hash = "sha256-lrdVdNo8rvQuVc4TN0UWi3ViZSO0V9Za0dC0vdZmxHY=";
   };
 
-  cargoHash = "sha256-+f6k1I2rlE6mfIEislvEkWNrJp8KDHlXxTbT1ri39S0=";
+  cargoHash = "sha256-PDNIWLc2c6tdlKYIcqEalIxIq14DkMJ8iw9rt38LBvU=";
 
   nativeBuildInputs = [
     cmake
