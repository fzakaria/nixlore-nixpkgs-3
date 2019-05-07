From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bump to 25.1
Date: Tue, 07 May 2019 17:53:40 +0000
Message-ID: <61097.patch.f9ba2ac7a046@nixpkgs.nixlore.dev>
In-Reply-To: <61097@nixpkgs.nixlore.dev>
References: <61097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61097/commits/f9ba2ac7a046744a5548f46f6ededc97056a3e96
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index be38727f1eb8..50fedfa24932 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -66,7 +66,7 @@ let
 in
 stdenv.mkDerivation rec {
 
-  version = "0.25.0";
+  version = "0.25.1";
 
   meta = with lib; {
     homepage = "https://github.com/bazelbuild/bazel/";
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/${name}-dist.zip";
-    sha256 = "11wjy3zq5dal4l2svq8nvrygn2j2ii9sqsakcn9f27fmm2fgw97n";
+    sha256 = "0mphq8varg4y6k37by5ghwla2m7v7h14ivr5kmj1x0hzxcdb6ax5";
   };
 
   # Necessary for the tests to pass on Darwin with sandbox enabled.
