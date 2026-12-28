From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/34] cudaPackages.nccl-rdma-sharp-plugins: 2.7-unstable-2026-08-11 -> 2.7-unstable-2026-10-29
Date: Mon, 28 Dec 2026 03:58:31 +0000
Message-ID: <608339.patch.9c3ccb9b2b22@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/9c3ccb9b2b2218dc4e2ac2c5a2453623dbe8bc59
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035831.DWfgbV2JfpB1JXahPDVj-dLDmvL7xZ85WxfEuTcCmZs@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../cuda-modules/packages/nccl-rdma-sharp-plugins.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nccl-rdma-sharp-plugins.nix b/pkgs/development/cuda-modules/packages/nccl-rdma-sharp-plugins.nix
index a574df950e09..fc2a819204b2 100644
--- a/pkgs/development/cuda-modules/packages/nccl-rdma-sharp-plugins.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-rdma-sharp-plugins.nix
@@ -34,13 +34,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "nccl-rdma-sharp-plugins";
   # The last tag (v2.1.0) dates back to 2020; releases are only cut through HPC-X / DOCA-OFED.
-  version = "2.7-unstable-2026-08-11";
+  version = "2.7-unstable-2026-10-29";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
     repo = "nccl-rdma-sharp-plugins";
-    rev = "7daa9c64a2c496804c1d7a9284ca55b699716036";
-    hash = "sha256-rgcf/cUyYzuCLC/zJchvl4wP2N2yQxjMZbL/L4+86Dk=";
+    rev = "fe091ab661fc05c529a16070a673b0987a19daca";
+    hash = "sha256-+17EAZ0k3Hsq/dVBq7goyBBM4qAI0u4j3A7pMeaa5PU=";
   };
 
   nativeBuildInputs = [
