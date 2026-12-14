From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend-cli: 1.19.0 -> 1.19.1
Date: Mon, 14 Dec 2026 20:50:54 +0000
Message-ID: <602484.patch.c9528ea2d450@nixpkgs.nixlore.dev>
In-Reply-To: <602484@nixpkgs.nixlore.dev>
References: <602484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602484/commits/c9528ea2d450ba02ec94cd466c3a299ede7bf57f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/localsend-cli/package.nix b/pkgs/by-name/lo/localsend-cli/package.nix
index 02f72c28621f..887e646e96c3 100644
--- a/pkgs/by-name/lo/localsend-cli/package.nix
+++ b/pkgs/by-name/lo/localsend-cli/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "localsend-cli";
-  version = "1.19.0";
+  version = "1.19.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "localsend";
     repo = "localsend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9HDKDdYhiDow71C3xlgkBNnTFKM18QoTa3YADh6Dz88=";
+    hash = "sha256-o46tfQ0rgdp0wU2tAosWBIuGawN/BbFCSdQAnyGi8i4=";
   };
 
-  cargoHash = "sha256-Wkkn+gpYcvmYTVejwuq9PfVsfFm3IwwZQpRUuC7Ir8M=";
+  cargoHash = "sha256-mWkDXIWDCGveJdMsKHYKJyXVRBouq1w88Unp4Kb0LpA=";
 
   buildAndTestSubdir = "cli";
 
