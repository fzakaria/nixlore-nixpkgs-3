From: "Adam St. Amand" <adam.stamand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] xilinx-bootgen: capitalization in description
Date: Sun, 11 Jan 2026 05:18:19 +0000
Message-ID: <478929.patch.a187f082da9d@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/a187f082da9d7c4077052d0ec3adb9c7a36893dd
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xilinx-bootgen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xi/xilinx-bootgen/package.nix b/pkgs/by-name/xi/xilinx-bootgen/package.nix
index 9e8e1e4380cf..abb469379b9d 100644
--- a/pkgs/by-name/xi/xilinx-bootgen/package.nix
+++ b/pkgs/by-name/xi/xilinx-bootgen/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Generate Boot Images for Xilinx Zynq, ZU+, Versal, and Spartan UltraScale+ SoCs";
     longDescription = ''
-      Bootgen for Xilinx Zynq, ZU+, Versal, and Spartan Ultrascale+ SoCs,
+      Bootgen for Xilinx Zynq, ZU+, Versal, and Spartan UltraScale+ SoCs,
       without code related to generating obfuscated key and without code
       to support FPGA encryption and authentication. These features are
       only available as part of Bootgen shipped with Vivado tools.
