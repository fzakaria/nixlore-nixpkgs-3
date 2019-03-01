From: "Daniel Garzon" <d3@digitalasset.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel: 0.22.0 -> 0.23.0
Date: Fri, 01 Mar 2019 18:28:46 +0000
Message-ID: <56587.patch.4082bafd48c1@nixpkgs.nixlore.dev>
In-Reply-To: <56587@nixpkgs.nixlore.dev>
References: <56587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56587/commits/4082bafd48c121e6cf25bb236d31badbeb70bb3e
X-GitHub-Login: dgarzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index eb9f0d106d10..5e597f0364ff 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -61,7 +61,7 @@ let
 in
 stdenv.mkDerivation rec {
 
-  version = "0.22.0";
+  version = "0.23.0";
 
   meta = with lib; {
     homepage = "https://github.com/bazelbuild/bazel/";
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/${name}-dist.zip";
-    sha256 = "0hannnvia8rvmi2v5d97j1f6wv0m1kxkd5hq4aqp0dqjr0ka4q38";
+    sha256 = "1hdcq0dg6lllz2wkbkfaa09qnx09p2mhcxxfxga6x0wqchn9rbrd";
   };
 
   sourceRoot = ".";
