From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmenu: 2017-04-10 -> 2018-01-01
Date: Fri, 12 Jan 2018 15:30:47 +0000
Message-ID: <33790.patch.563e2e322699@nixpkgs.nixlore.dev>
In-Reply-To: <33790@nixpkgs.nixlore.dev>
References: <33790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33790/commits/563e2e3226990be59687474144ea2ac51686d151
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pmenu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pmenu/default.nix b/pkgs/applications/misc/pmenu/default.nix
index 2472b05a2e0b..b14bb445b5d1 100644
--- a/pkgs/applications/misc/pmenu/default.nix
+++ b/pkgs/applications/misc/pmenu/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "pmenu-${version}";
-  version = "2017-04-10";
+  version = "2018-01-01";
 
   src = fetchFromGitLab {
     owner = "o9000";
     repo = "pmenu";
-    rev = "87fec9ddf594f1046d03348de2bafcfa6e94cfd1";
-    sha256 = "0ynhml46bi5k52v7fw2pjpcac9dswkmlvh6gynvnyqjp4p153fl4";
+    rev = "f98a5bdf20deb0b7f0543e5ce6a8f5574f695e07";
+    sha256 = "131nqafbmbfpgsgss27pz4cyb9fb29m5h1ai1fyvcn286rr9dnp2";
   };
 
   nativeBuildInputs = [ python2Packages.wrapPython ];
