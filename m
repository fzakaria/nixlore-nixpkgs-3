From: "Nick Bathum" <nickbathum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra 9.0.2 -> 9.0.4
Date: Thu, 01 Aug 2019 16:14:50 +0000
Message-ID: <65732.patch.bad033aaa7be@nixpkgs.nixlore.dev>
In-Reply-To: <65732@nixpkgs.nixlore.dev>
References: <65732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65732/commits/bad033aaa7be98cff202ac7aa5b8336454752dd1
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 0878e058c3e2..d68fd5e7e92d 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -6,11 +6,11 @@
 
 in stdenv.mkDerivation {
 
-  name = "ghidra-9.0.2";
+  name = "ghidra-9.0.4";
 
   src = fetchurl {
-    url = https://ghidra-sre.org/ghidra_9.0.2_PUBLIC_20190403.zip;
-    sha256 = "10ffd65c266e9f5b631c8ed96786c41ef30e2de939c3c42770573bb3548f8e9f";
+    url = https://ghidra-sre.org/ghidra_9.0.4_PUBLIC_20190516.zip;
+    sha256 = "1gqqxk57hswwgr97qisqivcfgjdxjipfdshyh4r76dyrfpa0q3d5";
   };
 
   nativeBuildInputs = [
