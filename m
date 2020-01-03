From: "Danju Visvanathan" <danju@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .
Date: Fri, 03 Jan 2020 00:46:40 +0000
Message-ID: <76851.patch.8d4a5e46c32a@nixpkgs.nixlore.dev>
In-Reply-To: <76851@nixpkgs.nixlore.dev>
References: <76851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76851/commits/8d4a5e46c32a7f4f8e96d13d6806747c1a24b640
X-GitHub-Login: danjuv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index 6b01b8ef0418..da69000a5e49 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -110,7 +110,7 @@ let
   remote_java_tools = stdenv.mkDerivation {
     name = "remote_java_tools_${system}";
 
-    src = srcDepsSet."java_tools_javac11_${system}-v6.1.zip";
+    src = srcDepsSet."java_tools_javac11_${system}-v7.0.zip";
 
     nativeBuildInputs = [ autoPatchelfHook unzip ];
     buildInputs = [ gcc-unwrapped ];
