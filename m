From: "Gergely Risko" <errge@nilcons.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixUnstable: Update to 1.8pre3774_b72e93b
Date: Fri, 29 Aug 2014 09:43:57 +0000
Message-ID: <3848.patch.e9a9dad7389d@nixpkgs.nixlore.dev>
In-Reply-To: <3848@nixpkgs.nixlore.dev>
References: <3848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3848/commits/e9a9dad7389d2e5388c5aa3c2f22c4cd4a46d681
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/unstable.nix b/pkgs/tools/package-management/nix/unstable.nix
index bba53b0002fc..31d37ab9fe7e 100644
--- a/pkgs/tools/package-management/nix/unstable.nix
+++ b/pkgs/tools/package-management/nix/unstable.nix
@@ -5,11 +5,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "nix-1.8pre3766_809ca33";
+  name = "nix-1.8pre3774_b72e93b";
 
   src = fetchurl {
-    url = "http://hydra.nixos.org/build/13584170/download/5/${name}.tar.xz";
-    sha256 = "e6d91e73aabf8e8912f9701bf87b66089c197c5b8c8fbcc1707b888c88b96dfd";
+    url = "http://hydra.nixos.org/build/13826349/download/5/${name}.tar.xz";
+    sha256 = "16id6wcng9pc8g8qszk3v7g51ja4rwfnlypcqfgfx2g4i2x58z1m";
   };
 
   nativeBuildInputs = [ perl pkgconfig ];
