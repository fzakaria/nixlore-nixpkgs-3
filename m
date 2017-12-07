From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] nix-plugins: 4.0.1 -> 4.0.2
Date: Thu, 07 Dec 2017 16:42:22 +0000
Message-ID: <32416.patch.051c85a91ae9@nixpkgs.nixlore.dev>
In-Reply-To: <32416@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416/commits/051c85a91ae9eb044f6e67ee0bed15f0bc26dfa4
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 74914dd075e19d8d18d0098ee60b5e0e95c9be22)
---
 pkgs/development/libraries/nix-plugins/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nix-plugins/4.nix b/pkgs/development/libraries/nix-plugins/4.nix
index bf48997c2799..c2c5858ca75a 100644
--- a/pkgs/development/libraries/nix-plugins/4.nix
+++ b/pkgs/development/libraries/nix-plugins/4.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, nix, cmake, pkgconfig, boost }:
-let version = "4.0.1"; in
+let version = "4.0.2"; in
 stdenv.mkDerivation {
   name = "nix-plugins-${version}";
 
@@ -7,7 +7,7 @@ stdenv.mkDerivation {
     owner = "shlevy";
     repo = "nix-plugins";
     rev = version;
-    sha256 = "1v7wf9l1zjlvpy23v03q5lc8d16isqb7wv1nqry1jjm0bcva72jg";
+    sha256 = "0cr1lz788rw7kxfs2acplhdl5cv8qrfh4kdqxi0p63ajnd303k8c";
   };
 
   nativeBuildInputs = [ cmake pkgconfig ];
