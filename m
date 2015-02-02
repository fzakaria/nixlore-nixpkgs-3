From: "Waylon Cude" <waylon531@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated to latest version of 0ad
Date: Mon, 02 Feb 2015 02:36:06 +0000
Message-ID: <6096.patch.d100135aa215@nixpkgs.nixlore.dev>
In-Reply-To: <6096@nixpkgs.nixlore.dev>
References: <6096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6096/commits/d100135aa215a8f310aff045d6374b4a7cb5525c
X-GitHub-Login: waylon531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/0ad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/0ad/default.nix b/pkgs/games/0ad/default.nix
index 78b76f1ac364..e0e5eb2ad282 100644
--- a/pkgs/games/0ad/default.nix
+++ b/pkgs/games/0ad/default.nix
@@ -9,7 +9,7 @@
 assert withEditor -> wxGTK != null;
 
 let
-  version = "0.0.16";
+  version = "0.0.17";
 
   releaseType = "alpha";
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://releases.wildfiregames.com/0ad-${version}-${releaseType}-unix-build.tar.xz";
-    sha256 = "cb965ef7e292bc3a2f1f598a9695e16ff4d786398f384a1ec7d5f9bfe2626de5";
+    sha256 = "ef144d44fe8a8abd29a4642999a58a596b8f0d0e1f310065f5ce1dfbe29c3aeb";
   };
 
   buildInputs = [
