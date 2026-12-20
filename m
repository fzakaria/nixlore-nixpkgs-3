From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-cudnn-frontend: 1.34.0 -> 1.35.1
Date: Sun, 20 Dec 2026 01:22:02 +0000
Message-ID: <604889.patch.8fa4c67b852a@nixpkgs.nixlore.dev>
In-Reply-To: <604889@nixpkgs.nixlore.dev>
References: <604889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604889/commits/8fa4c67b852aae126cb0647555aa0464d4ef7007
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/packages/cudnn-frontend/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index f29e81e8a8ae..2d170d895451 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -35,13 +35,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.34.0";
+  version = "1.35.1";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SSerRbEFy+f1Z5sMY3XOgwnjmtv1iOo0VIEiXSnSAyA=";
+    hash = "sha256-/xKvG1/URTiNc219H5gyqve1scTUu1uefg0gSlMLux0=";
   };
 
   # nlohmann_json should be the only vendored dependency.
