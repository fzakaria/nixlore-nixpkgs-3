From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circom: 2.2.3 -> 2.3.0
Date: Wed, 30 Dec 2026 23:07:59 +0000
Message-ID: <609603.patch.3f593ea76342@nixpkgs.nixlore.dev>
In-Reply-To: <609603@nixpkgs.nixlore.dev>
References: <609603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609603/commits/3f593ea763421f1bc1e2ec8d2cca4df3ea5ec397
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/circom/package.nix b/pkgs/by-name/ci/circom/package.nix
index f0614c81400e..0394c3446352 100644
--- a/pkgs/by-name/ci/circom/package.nix
+++ b/pkgs/by-name/ci/circom/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "circom";
-  version = "2.2.3";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "iden3";
     repo = "circom";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-om9rLaQAimbBQx3kl+OlRpewqYcEEu0MiudaFfSDI2A=";
+    hash = "sha256-ANYz4hmFvW56O6ZxKAU7GQ2Bsm1jRlikupj0MDYgvsM=";
   };
 
-  cargoHash = "sha256-h7jdcSXQ0qcsWcG7d0nb2iQCsQmXFj9hO5NAptwVe28=";
+  cargoHash = "sha256-NbSrz+NL1HriEAXFy7D7GiB2tqvd11rMpGeijcD1SHI=";
   doCheck = false;
 
   meta = {
