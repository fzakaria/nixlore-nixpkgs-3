From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonschema-cli: 0.65.0 -> 0.67.0
Date: Mon, 21 Dec 2026 14:13:03 +0000
Message-ID: <605559.patch.b11b3821cb39@nixpkgs.nixlore.dev>
In-Reply-To: <605559@nixpkgs.nixlore.dev>
References: <605559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605559/commits/b11b3821cb39717f58762b37f924d85d54d8d5cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonschema-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
index 8bc324ca8f1c..561e11263a12 100644
--- a/pkgs/by-name/js/jsonschema-cli/package.nix
+++ b/pkgs/by-name/js/jsonschema-cli/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jsonschema-cli";
-  version = "0.65.0";
+  version = "0.67.0";
   __structuredAttrs = true;
 
   src = fetchCrate {
     pname = "jsonschema-cli";
     inherit (finalAttrs) version;
-    hash = "sha256-mm4YQ73Jd9+gJG6AW6pkt6G+1hIZhJYHOdPpdIPQexo=";
+    hash = "sha256-loJVPFtICqWgAe4wsOTxwR4yQ7xI759h+byLoMNXfY0=";
   };
 
-  cargoHash = "sha256-Auw3s8DQbcJWMjzeqovO+iSwElSuVecu9ywKgW4bX3Q=";
+  cargoHash = "sha256-e1l7ACtiOZ9cuUHyvcf01rkiRWKMz1qTQuvLpFfKMLQ=";
 
   nativeBuildInputs = [
     pkg-config
