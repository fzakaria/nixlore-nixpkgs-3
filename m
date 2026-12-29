From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datafusion-cli: 56.0.0 -> 56.1.0
Date: Tue, 29 Dec 2026 14:49:20 +0000
Message-ID: <608956.patch.709f1a6a4831@nixpkgs.nixlore.dev>
In-Reply-To: <608956@nixpkgs.nixlore.dev>
References: <608956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608956/commits/709f1a6a48317c82b6c1ad57d863f948c0ceba2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datafusion-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datafusion-cli/package.nix b/pkgs/by-name/da/datafusion-cli/package.nix
index 917bb678b160..b6dfed122ce0 100644
--- a/pkgs/by-name/da/datafusion-cli/package.nix
+++ b/pkgs/by-name/da/datafusion-cli/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datafusion-cli";
-  version = "56.0.0";
+  version = "56.1.0";
 
   src = fetchFromGitHub {
     name = "datafusion-cli-source";
     owner = "apache";
     repo = "datafusion";
     tag = finalAttrs.version;
-    hash = "sha256-rGwoyWSH4PkwtEwS9WCMHur3X7AfoS5XuKL7ddeCQfQ=";
+    hash = "sha256-ONglL/TWHNT2k267l4AN1pFEOLuS5/5zCyy3GidMbps=";
   };
 
-  cargoHash = "sha256-RpBUkkiKudO4sxUFRsuCdsV9oae2OnM/htCDGMnZyuw=";
+  cargoHash = "sha256-H2FuQXLOT7AdYth03ILjphpaMooUCpK0u66f1El2QZ4=";
 
   nativeBuildInputs = [ pkg-config ];
 
