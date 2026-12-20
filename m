From: "Adam St. Amand" <adam.stamand@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xilinx-bootgen: capitalization in description
Date: Sun, 20 Dec 2026 04:55:34 +0000
Message-ID: <604940.patch.a5207e7b2642@nixpkgs.nixlore.dev>
In-Reply-To: <604940@nixpkgs.nixlore.dev>
References: <604940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604940/commits/a5207e7b2642932ec238d8ee8c1b23433b85fed2
X-GitHub-Login: adam-stamand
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
