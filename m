From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pynac: switch to python3
Date: Mon, 18 Nov 2019 22:56:08 +0000
Message-ID: <73722.patch.577901ade283@nixpkgs.nixlore.dev>
In-Reply-To: <73722@nixpkgs.nixlore.dev>
References: <73722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73722/commits/577901ade283296d78c6d095fedff18fe8b25363
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/pynac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/pynac/default.nix b/pkgs/applications/science/math/pynac/default.nix
index 4022383dbc7d..793a76f08592 100644
--- a/pkgs/applications/science/math/pynac/default.nix
+++ b/pkgs/applications/science/math/pynac/default.nix
@@ -4,7 +4,7 @@
 , pkgconfig
 , flint
 , gmp
-, python2
+, python3
 , singular
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     gmp
     singular
     singular
-    python2
+    python3
   ];
 
   nativeBuildInputs = [
