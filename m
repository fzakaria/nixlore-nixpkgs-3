From: "Siarhei Zirukin" <ftrvxmtrx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upgrade gqrx 2.3.0 -> 2.3.2
Date: Sun, 21 Dec 2014 20:58:37 +0000
Message-ID: <5423.patch.159ccf84ca37@nixpkgs.nixlore.dev>
In-Reply-To: <5423@nixpkgs.nixlore.dev>
References: <5423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5423/commits/159ccf84ca37ec32f14ed58592bafff0d0cc0a8d
X-GitHub-Login: ftrvxmtrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gqrx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gqrx/default.nix b/pkgs/applications/misc/gqrx/default.nix
index d0a57e4cec27..169331ceb733 100644
--- a/pkgs/applications/misc/gqrx/default.nix
+++ b/pkgs/applications/misc/gqrx/default.nix
@@ -8,11 +8,11 @@ assert pulseaudioSupport -> pulseaudio != null;
 
 stdenv.mkDerivation rec {
   name = "gqrx-${version}";
-  version = "2.3.0";
+  version = "2.3.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/gqrx/${version}/${name}.tar.xz";
-    sha256 = "0fyfkdd2ailg54ppv1y2fy2c692jmlmsyl1lxr20lyn6bvd9gpyn";
+    sha256 = "1vfqqa976xlbapqkpc9nka364zydvsy18xiwfqjy015kpasshdz1";
   };
 
   buildInputs = [
