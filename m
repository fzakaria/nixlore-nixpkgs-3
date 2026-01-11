From: "Adam St. Amand" <adam.stamand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] xilinx-bootgen: update long description
Date: Sun, 11 Jan 2026 05:18:18 +0000
Message-ID: <478929.patch.5859fbe8b8eb@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/5859fbe8b8eba28e9cfad8e138e209b978cba386
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
