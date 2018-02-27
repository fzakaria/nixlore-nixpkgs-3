From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iana-etc: 20180108 -> 20180131
Date: Tue, 27 Feb 2018 03:27:20 +0000
Message-ID: <35724.patch.ebd83cbcc57a@nixpkgs.nixlore.dev>
In-Reply-To: <35724@nixpkgs.nixlore.dev>
References: <35724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35724/commits/ebd83cbcc57a4f9ffb9b9efa4eff02934b4f2d6b
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- found 20180131 in filename of file in /nix/store/r3cyan1y936z2s0qvd7xgbx88zj58k3l-iana-etc-20180131
---
 pkgs/data/misc/iana-etc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/iana-etc/default.nix b/pkgs/data/misc/iana-etc/default.nix
index 6b1abad02d74..7964d5e934ac 100644
--- a/pkgs/data/misc/iana-etc/default.nix
+++ b/pkgs/data/misc/iana-etc/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "iana-etc-${version}";
-  version = "20180108";
+  version = "20180131";
 
   src = fetchurl {
     url = "https://github.com/Mic92/iana-etc/releases/download/${version}/iana-etc-${version}.tar.gz";
-    sha256 = "1x4jacrvjwcsan88rg2wf2a8bajsglg6w4396vbr18zh0sya84a2";
+    sha256 = "0p16anhppagfwaxk21v7pzrw34yqg0fd8rh7fvbi71yxx80c9d3w";
   };
 
   installPhase = ''
