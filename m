From: "Latebricole" <32686187+Latebricole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghidra: 9.04 -> 9.1
Date: Sat, 30 Nov 2019 21:50:28 +0000
Message-ID: <74752.patch.1f4fe9041d01@nixpkgs.nixlore.dev>
In-Reply-To: <74752@nixpkgs.nixlore.dev>
References: <74752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74752/commits/1f4fe9041d01cd8b95794fb2bf5dfd1cd0212ab1
X-GitHub-Login: Latebricole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated Ghidra from 9.04 to 9.1
---
 pkgs/tools/security/ghidra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index d68fd5e7e92d..f753c2d821d1 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -6,11 +6,11 @@
 
 in stdenv.mkDerivation {
 
-  name = "ghidra-9.0.4";
+  name = "ghidra-9.1";
 
   src = fetchurl {
-    url = https://ghidra-sre.org/ghidra_9.0.4_PUBLIC_20190516.zip;
-    sha256 = "1gqqxk57hswwgr97qisqivcfgjdxjipfdshyh4r76dyrfpa0q3d5";
+    url = https://ghidra-sre.org/ghidra_9.1_PUBLIC_20191023.zip;
+    sha256 = "0pl7s59008gvgwz4mxp7rz3xr3vaa12a6s5zvx2yr9jxx3gk1l99";
   };
 
   nativeBuildInputs = [
