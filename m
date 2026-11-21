From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] Revert "stardust-xr-protostar: 0.52.0 -> 0.53.0"
Date: Sat, 21 Nov 2026 12:32:29 +0000
Message-ID: <591265.patch.f6e73d844e60@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/f6e73d844e60e2e0982c43e2180829a38940e3ce
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-protostar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-protostar/package.nix b/pkgs/by-name/st/stardust-xr-protostar/package.nix
index 417e5ad4eedf..1087a53c78f9 100644
--- a/pkgs/by-name/st/stardust-xr-protostar/package.nix
+++ b/pkgs/by-name/st/stardust-xr-protostar/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-protostar";
-  version = "0.53.0";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "protostar";
     rev = finalAttrs.version;
-    hash = "sha256-hsjVesImn5mHZ7ptcGB4yD2rNxgM55ShBkSU8pdp+UU=";
+    hash = "sha256-0120gB7Rh4RVQx7GeaNn/v81+a8+WymUUvrIP/1oMM0=";
   };
 
   env.STARDUST_RES_PREFIXES = "${finalAttrs.src}/res";
 
-  cargoHash = "sha256-f/lZ6s6u8xvIiAkS9DnOJFRWnYWru9pVHHE6lrPIRU4=";
+  cargoHash = "sha256-1p5E+J1Axtan/fMRSlix0/dPCJACVwpdqsmRc29kumE=";
 
   __structuredAttrs = true;
 
