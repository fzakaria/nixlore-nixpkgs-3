From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose-cli: 1.60.2 -> 1.64.0
Date: Mon, 21 Dec 2026 20:49:20 +0000
Message-ID: <605707.patch.ca2b3be43681@nixpkgs.nixlore.dev>
In-Reply-To: <605707@nixpkgs.nixlore.dev>
References: <605707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605707/commits/ca2b3be436810d1708cdbe631c6fba58893ab96f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index 1de65717fb1a..59ef168d9372 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -33,16 +33,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "goose-cli";
-  version = "1.60.2";
+  version = "1.64.0";
 
   src = fetchFromGitHub {
     owner = "aaif-goose";
     repo = "goose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gXk9tnTp9vfL1/9BEJ7TYBZdemAnoc039pMzabRqxhU=";
+    hash = "sha256-RtiWnPWGbE/TXfwsmwBxwtDZ/yjjxCfcGXimizB14gQ=";
   };
 
-  cargoHash = "sha256-vqKRl4qxlHDEqe652BPtfnWvsee/X0rwaFcuY9AoA7Q=";
+  cargoHash = "sha256-K/YHkectbQyEDfo+GszVf3YvUN+v13nSKTR2PD5aOo8=";
 
   cargoBuildFlags = [
     "--bin"
