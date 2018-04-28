From: "Mathieu Boespflug" <m@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel: 0.11.1 -> 0.12.0
Date: Sat, 28 Apr 2018 19:29:37 +0000
Message-ID: <39661.patch.0c4601ca65d6@nixpkgs.nixlore.dev>
In-Reply-To: <39661@nixpkgs.nixlore.dev>
References: <39661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39661/commits/0c4601ca65d6ae7f59b710f35578e7ee04563944
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index 593fe6c159b2..71419fae13b3 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
 
-  version = "0.11.1";
+  version = "0.12.0";
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/bazelbuild/bazel/";
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
-    sha256 = "e8d762bcc01566fa50952c8028e95cfbe7545a39b8ceb3a0d0d6df33b25b333f";
+    sha256 = "0m3phbmmycc5rskm67i97ffr7j1bm34wmdwdqzylcl0ldp3psgiv";
   };
 
   sourceRoot = ".";
