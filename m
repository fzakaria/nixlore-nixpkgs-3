From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenlight-stream: 2.4.2-unstable-2026-12-07 -> 2.4.2-unstable-2026-12-14
Date: Sun, 20 Dec 2026 22:51:46 +0000
Message-ID: <605249.patch.d414af5e66b4@nixpkgs.nixlore.dev>
In-Reply-To: <605249@nixpkgs.nixlore.dev>
References: <605249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605249/commits/d414af5e66b4cf2d1014e877b12265cc5a5d2626
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220225146.-v8Zbm0Bu0AMOL8HlR3ipwzmd0ZA6nPlFkZY_woFP0o@z>

---
 pkgs/by-name/gr/greenlight-stream/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/greenlight-stream/package.nix b/pkgs/by-name/gr/greenlight-stream/package.nix
index a06414616bae..d58e918a4993 100644
--- a/pkgs/by-name/gr/greenlight-stream/package.nix
+++ b/pkgs/by-name/gr/greenlight-stream/package.nix
@@ -17,18 +17,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "greenlight-stream";
-  version = "2.4.2-unstable-2026-12-07";
+  version = "2.4.2-unstable-2026-12-14";
 
   src = fetchFromGitHub {
     owner = "unknownskl";
     repo = "greenlight";
-    rev = "ed35a59dbf3ab600a57da480983bb681f5520ac9";
-    hash = "sha256-LlkPe0PYA7ZIkVrzho/bsy138iGQXP9TkbWfN/jDGyM=";
+    rev = "92b072811a91f512c4f2434e90ce8507a7faa528";
+    hash = "sha256-Vr8P5KP0Es+PydkpowIHnO03Ry6p8f54bmNtT90SWJQ=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-lRLKd7XV5VzdrlY2R65OdpWkSF9pRdHEriY810kSgI0=";
+    hash = "sha256-BPKB0cvPqEAvNxSb6h2Q4tFTzSmwbaWVUx65jUIm2UQ=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
