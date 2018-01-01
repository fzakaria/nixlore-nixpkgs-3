From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckb: 0.2.8 -> 2018-01-01
Date: Mon, 01 Jan 2018 19:09:05 +0000
Message-ID: <33286.patch.82021aa07daa@nixpkgs.nixlore.dev>
In-Reply-To: <33286@nixpkgs.nixlore.dev>
References: <33286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33286/commits/82021aa07daabf61ea8e60f0b91f4c401febcff3
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ckb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/ckb/default.nix b/pkgs/tools/misc/ckb/default.nix
index a0dbc6fd4fe9..59a8fe933352 100644
--- a/pkgs/tools/misc/ckb/default.nix
+++ b/pkgs/tools/misc/ckb/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, libudev, pkgconfig, qtbase, qmake, zlib }:
 
 stdenv.mkDerivation rec {
-  version = "0.2.8";
+  version = "2018-01-01";
   name = "ckb-next-${version}";
 
   src = fetchFromGitHub {
     owner = "mattanger";
     repo = "ckb-next";
-    rev = "v${version}";
-    sha256 = "0b3h1d54mdyfcx46zvsd7dfqf2656h4jjkiw044170gnfdzxjb3w";
+    rev = "a0e35b5ba4d624210bf40f6c20891d8327ea17dc";
+    sha256 = "14lkhwmpka9vy2xrrsh3lbhqz3dkjvvqshqpg1h1w8qsqaqk3r6m";
   };
 
   buildInputs = [
