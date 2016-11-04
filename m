From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/29] dxflib: 2.5.0.0-1 -> 3.12.2
Date: Fri, 04 Nov 2016 02:11:46 +0000
Message-ID: <20142.patch.f10064be4526@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/f10064be45264491e68b0720a2d651686c79494f
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dxflib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/dxflib/default.nix b/pkgs/development/libraries/dxflib/default.nix
index f9c58857731c..832b013123dd 100644
--- a/pkgs/development/libraries/dxflib/default.nix
+++ b/pkgs/development/libraries/dxflib/default.nix
@@ -1,7 +1,7 @@
-{stdenv, fetchurl}: 
+{stdenv, fetchurl}:
 
 stdenv.mkDerivation rec {
-  version = "2.5.0.0-1";
+  version = "3.12.2";
   name = "dxflib-${version}";
   src = fetchurl {
     url = "http://www.qcad.org/archives/dxflib/${name}.src.tar.gz";
