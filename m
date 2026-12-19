From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-graphics-compiler: 2.42.6 -> 2.43.9
Date: Sat, 19 Dec 2026 12:39:11 +0000
Message-ID: <604630.patch.cbf4846c69f2@nixpkgs.nixlore.dev>
In-Reply-To: <604630@nixpkgs.nixlore.dev>
References: <604630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604630/commits/cbf4846c69f2ec9bbeb31e69d52844144ab71417
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/intel/intel-graphics-compiler/releases/tag/v2.43.9

Assisted-by: DeepSeek Harness (claude-fable-5-2)
---
 pkgs/by-name/in/intel-graphics-compiler/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index c30f7df41ccc..cad41eb0125e 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -19,7 +19,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "intel-graphics-compiler";
-  version = "2.42.6";
+  version = "2.43.9";
 
   srcs = [
     (fetchFromGitHub {
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
       owner = "intel";
       repo = "intel-graphics-compiler";
       tag = "v${version}";
-      hash = "sha256-QB+b31eYgR4d0g5dMSChsgd5a6Rg5mR8RB2MHSC2SSI=";
+      hash = "sha256-EMV/2ApIJmVmCa3xYiGnmu/EToX4kM+6MRAU/4lbulA=";
     })
     (fetchFromGitHub {
       name = "llvm-project";
@@ -40,8 +40,8 @@ stdenv.mkDerivation rec {
       name = "vc-intrinsics";
       owner = "intel";
       repo = "vc-intrinsics";
-      tag = "v0.25.0";
-      hash = "sha256-ozc1w3V5RqWHwqNHuefZJMN8RAYxrJxH9bd1BEqxfiQ=";
+      tag = "v0.26.0";
+      hash = "sha256-FK2XJYHOKstFHo8LwajwwKzzZaUtiF0p0jjatOk2UOU=";
     })
     (fetchFromGitHub {
       name = "opencl-clang";
@@ -54,8 +54,8 @@ stdenv.mkDerivation rec {
       name = "llvm-spirv";
       owner = "KhronosGroup";
       repo = "SPIRV-LLVM-Translator";
-      tag = "v22.1.7";
-      hash = "sha256-3yOvvT7cJ4Smz3aOJH6kh7CmfMNWaBAz6qxPnRA7zlE=";
+      tag = "v22.1.8";
+      hash = "sha256-EVE6UDUPDPvE67kPIoRQd5raUYkSbM9s3qb3JoLV7fU=";
     })
   ];
 
