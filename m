From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] x11idle: update version, repository
Date: Mon, 26 Feb 2018 15:50:05 +0000
Message-ID: <35676.patch.163d2dede60f@nixpkgs.nixlore.dev>
In-Reply-To: <35676@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676/commits/163d2dede60f22827fcfb5acf5239403b3f91364
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/x11idle/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
index 8ebc50473586..771934d2da57 100644
--- a/pkgs/tools/misc/x11idle/default.nix
+++ b/pkgs/tools/misc/x11idle/default.nix
@@ -1,12 +1,12 @@
 { stdenv, xlibs, fetchgit, libXScrnSaver, libX11 }:
 
 stdenv.mkDerivation {
-  name = "x11idle-unstable-2017-07-01";
+  name = "x11idle-unstable-2018-02-26";
 
   src = fetchgit {
-    url = "git://orgmode.org/org-mode.git";
-    rev = "fbd865941f3105f689f78bf053bb3b353b9b8a23";
-    sha256 = "0ma3m48f4s38xln0gl1ww9i5x28ij0ipxc94kx5h2931zy7lqzvz";
+    url = "https://code.orgmode.org/bzg/org-mode.git";
+    rev = "e445894c0d35e670faf1566a3af365e719746172";
+    sha256 = "1pdxn73pdb9fhch7nsr97n8vwbbw5xd47zjxlkxyqcrrc5plx978";
   };
 
   buildInputs = [ libXScrnSaver libX11 ];
