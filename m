From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] !fixup
Date: Tue, 26 Mar 2019 16:52:32 +0000
Message-ID: <58383.patch.368e39861f32@nixpkgs.nixlore.dev>
In-Reply-To: <58383@nixpkgs.nixlore.dev>
References: <58383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58383/commits/368e39861f326b7711a6330b5e59d5280a6c3511
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/samim-fonts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/samim-fonts/default.nix b/pkgs/data/fonts/samim-fonts/default.nix
index 3cc82624e89d..620e2fdcfb9c 100644
--- a/pkgs/data/fonts/samim-fonts/default.nix
+++ b/pkgs/data/fonts/samim-fonts/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "samim-font";
+  pname = "samim-fonts";
   version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "rastikerdar";
-    repo = name;
+    repo = "samim-font";
     rev = "v${version}";
     sha256 = "1mp0pgbn9r098ilajwzag7c21shwb13mq61ly9av0mfbpnhkkjqk";
   };
