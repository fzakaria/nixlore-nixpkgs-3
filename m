From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenlight-stream: 2.4.2-unstable-2026-12-14 -> 2.4.2-unstable-2026-12-28
Date: Sat, 02 Jan 2027 10:16:39 +0000
Message-ID: <610503.patch.4273f4571ca8@nixpkgs.nixlore.dev>
In-Reply-To: <610503@nixpkgs.nixlore.dev>
References: <610503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610503/commits/4273f4571ca8654a0213eb990e9f09326e6c52f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greenlight-stream/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/greenlight-stream/package.nix b/pkgs/by-name/gr/greenlight-stream/package.nix
index d58e918a4993..88158016a577 100644
--- a/pkgs/by-name/gr/greenlight-stream/package.nix
+++ b/pkgs/by-name/gr/greenlight-stream/package.nix
@@ -17,18 +17,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "greenlight-stream";
-  version = "2.4.2-unstable-2026-12-14";
+  version = "2.4.2-unstable-2026-12-28";
 
   src = fetchFromGitHub {
     owner = "unknownskl";
     repo = "greenlight";
-    rev = "92b072811a91f512c4f2434e90ce8507a7faa528";
-    hash = "sha256-Vr8P5KP0Es+PydkpowIHnO03Ry6p8f54bmNtT90SWJQ=";
+    rev = "8e3774f71ae982832252180220e1264f9f78668e";
+    hash = "sha256-hgQ3DHZAd90+DQ8yLNIhD2kuvUk97SsF/+tuVuyKSvg=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-BPKB0cvPqEAvNxSb6h2Q4tFTzSmwbaWVUx65jUIm2UQ=";
+    hash = "sha256-6A4mljMiCXioU8hbEa7HivmT02XpQNi6WZbWMTpd0fc=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
