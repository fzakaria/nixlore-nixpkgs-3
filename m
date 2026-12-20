From: "Adam St. Amand" <adam.stamand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xilinx-bootgen: update long description
Date: Sun, 20 Dec 2026 04:55:33 +0000
Message-ID: <604940.patch.3c4b271b908d@nixpkgs.nixlore.dev>
In-Reply-To: <604940@nixpkgs.nixlore.dev>
References: <604940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604940/commits/3c4b271b908dfb13109ee6ab931461116d36b0f6
X-GitHub-Login: adam-stamand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220045533.S9-3hiEe6dceSrd0pclZh2341qempY3Z0u6tQkqL_wE@z>

---
 pkgs/by-name/xi/xilinx-bootgen/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xi/xilinx-bootgen/package.nix b/pkgs/by-name/xi/xilinx-bootgen/package.nix
index edf1f9227fe1..9e8e1e4380cf 100644
--- a/pkgs/by-name/xi/xilinx-bootgen/package.nix
+++ b/pkgs/by-name/xi/xilinx-bootgen/package.nix
@@ -32,12 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Generate Boot Images for Xilinx Zynq, ZU+, Versal and Spartan UltraScale+ SoCs";
+    description = "Generate Boot Images for Xilinx Zynq, ZU+, Versal, and Spartan UltraScale+ SoCs";
     longDescription = ''
-      Bootgen for Xilinx Zynq and ZU+ SoCs, without code related to generating
-      obfuscated key and without code to support FPGA encryption and
-      authentication. These features are only available as part of Bootgen
-      shipped with Vivado tools.
+      Bootgen for Xilinx Zynq, ZU+, Versal, and Spartan Ultrascale+ SoCs,
+      without code related to generating obfuscated key and without code
+      to support FPGA encryption and authentication. These features are
+      only available as part of Bootgen shipped with Vivado tools.
 
       For more details about Bootgen, please refer to Xilinx UG1283.
     '';
