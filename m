From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime: 1.2.9 -> 1.2.10
Date: Fri, 09 Mar 2018 06:57:40 +0000
Message-ID: <36610.patch.81aed5c01766@nixpkgs.nixlore.dev>
In-Reply-To: <36610@nixpkgs.nixlore.dev>
References: <36610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36610/commits/81aed5c01766a7e481b838eb300858821a65ab5b
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- Warning: no binary found that responded to help or version flags. (This warning appears even if the package isn't expected to have binaries.)
- found 1.2.10 with grep in /nix/store/i14qrs2nf387q4b0pcxw0jdn2fjvd2nd-librime-1.2.10
- found 1.2.10 in filename of file in /nix/store/i14qrs2nf387q4b0pcxw0jdn2fjvd2nd-librime-1.2.10
---
 pkgs/development/libraries/librime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/librime/default.nix b/pkgs/development/libraries/librime/default.nix
index a8877bdb2da9..34b555b792e9 100644
--- a/pkgs/development/libraries/librime/default.nix
+++ b/pkgs/development/libraries/librime/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   name = "librime-${version}";
-  version = "1.2.9";
+  version = "1.2.10";
 
   src = fetchFromGitHub {
     owner = "rime";
     repo = "librime";
     rev = "rime-${version}";
-    sha256 = "14jgnfm61ynm086x9v7wfmv2p14h0qp8lq4d2jqm21n821jsraj6";
+    sha256 = "1dah5clq3x8lrr2fyacyj4s4kicqaah2q6qm93l1621nm5qj3k1j";
   };
 
   nativeBuildInputs = [ cmake ];
