From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuchess: 6.2.1 -> 6.2.2
Date: Mon, 19 Oct 2015 09:33:28 +0000
Message-ID: <10475.patch.b2dfeb3e9a1e@nixpkgs.nixlore.dev>
In-Reply-To: <10475@nixpkgs.nixlore.dev>
References: <10475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10475/commits/b2dfeb3e9a1e16e5e5084d4f92c5e16cee78abdd
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://lists.gnu.org/archive/html/info-gnu/2015-10/msg00005.html
---
 pkgs/games/gnuchess/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/gnuchess/default.nix b/pkgs/games/gnuchess/default.nix
index 99ca90f5e2fc..b3b56c03fa3e 100644
--- a/pkgs/games/gnuchess/default.nix
+++ b/pkgs/games/gnuchess/default.nix
@@ -3,11 +3,10 @@ let
   s = # Generated upstream information
   rec {
     baseName="gnuchess";
-    version="6.2.1";
+    version="6.2.2";
     name="${baseName}-${version}";
-    hash="01pdmsxvgzi4fmvsclvy123z5js2aa81fjx12z5pni1ramrapjhp";
-    url="http://ftp.gnu.org/gnu/chess/gnuchess-6.2.1.tar.gz";
-    sha256="01pdmsxvgzi4fmvsclvy123z5js2aa81fjx12z5pni1ramrapjhp";
+    url="mirror://gnu/chess/${name}.tar.gz";
+    sha256="1a41ag03q66pwy3pjrmbxxjpzi9fcaiiaiywd7m9v25mxqac2xkp";
   };
   buildInputs = [
     flex
