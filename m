From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-protostar: 0.52.0 -> 0.53.0
Date: Tue, 22 Dec 2026 03:11:00 +0000
Message-ID: <605831.patch.74f0a6070bd9@nixpkgs.nixlore.dev>
In-Reply-To: <605831@nixpkgs.nixlore.dev>
References: <605831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605831/commits/74f0a6070bd9a8f70c8989b9b9152c6097214a4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222031100.reaDj6adY8_9-VpSFBBDch6D6NRBgcZl8ap7ovTOQY8@z>

---
 pkgs/by-name/st/stardust-xr-protostar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-protostar/package.nix b/pkgs/by-name/st/stardust-xr-protostar/package.nix
index 1087a53c78f9..417e5ad4eedf 100644
--- a/pkgs/by-name/st/stardust-xr-protostar/package.nix
+++ b/pkgs/by-name/st/stardust-xr-protostar/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-protostar";
-  version = "0.52.0";
+  version = "0.53.0";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "protostar";
     rev = finalAttrs.version;
-    hash = "sha256-0120gB7Rh4RVQx7GeaNn/v81+a8+WymUUvrIP/1oMM0=";
+    hash = "sha256-hsjVesImn5mHZ7ptcGB4yD2rNxgM55ShBkSU8pdp+UU=";
   };
 
   env.STARDUST_RES_PREFIXES = "${finalAttrs.src}/res";
 
-  cargoHash = "sha256-1p5E+J1Axtan/fMRSlix0/dPCJACVwpdqsmRc29kumE=";
+  cargoHash = "sha256-f/lZ6s6u8xvIiAkS9DnOJFRWnYWru9pVHHE6lrPIRU4=";
 
   __structuredAttrs = true;
 
