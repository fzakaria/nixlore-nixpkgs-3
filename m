From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsvlite: 28.0.0 -> 30.0.0
Date: Wed, 30 Dec 2026 05:46:08 +0000
Message-ID: <609297.patch.650b54bad34e@nixpkgs.nixlore.dev>
In-Reply-To: <609297@nixpkgs.nixlore.dev>
References: <609297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609297/commits/650b54bad34e759260b005809c0001066394712c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230054608.o9W2w6eMTGVYIDazOPIe49HUxhMqDiKE1Sr9qqzVfWQ@z>

---
 pkgs/by-name/qs/qsv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
index 4df9ffc6d1fb..f0ec8aac95af 100644
--- a/pkgs/by-name/qs/qsv/package.nix
+++ b/pkgs/by-name/qs/qsv/package.nix
@@ -35,7 +35,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "qsv";
-  version = "28.0.0";
+  version = "30.0.0";
 
   inherit buildFeatures;
 
@@ -43,10 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dathere";
     repo = "qsv";
     rev = finalAttrs.version;
-    hash = "sha256-cEahgrsV04ZK17j8fIU3NgKcC2VFTG4xnVvFXseVIs4=";
+    hash = "sha256-bVJHKuyYV8bZurGHB2DubZ4h178hpodSP/NzehiLDJM=";
   };
 
-  cargoHash = "sha256-Pm4VilMxVcm/BiZ3dZw3YJnhSsdrcmu4oSz7y1WiijM=";
+  cargoHash = "sha256-Xhi+/5hrRCztpajU9e6HVXsqCCRfIfaJ+wWVQWxdoJ8=";
 
   buildInputs = [
     aws-lc
