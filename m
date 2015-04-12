From: "C0DEHERO" <codehero@nerdpol.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonotic: update 0.7.0 -> 0.8.0
Date: Sun, 12 Apr 2015 19:21:49 +0000
Message-ID: <7342.patch.fbf5798e825e@nixpkgs.nixlore.dev>
In-Reply-To: <7342@nixpkgs.nixlore.dev>
References: <7342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7342/commits/fbf5798e825e720682ff16c5567e7919950abddf
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xonotic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
index 9db82d722d27..ba8245bb7006 100644
--- a/pkgs/games/xonotic/default.nix
+++ b/pkgs/games/xonotic/default.nix
@@ -8,11 +8,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "xonotic-0.7.0";
+  name = "xonotic-0.8.0";
 
   src = fetchurl {
     url = "http://dl.xonotic.org/${name}.zip";
-    sha256 = "21a5fb5493c269cd3843789cb8598f952d4196e8bc71804b9bd5808b646542c6";
+    sha256 = "0w336750sq8nwqljlcj3znk4iaj3nvn6id144d7j72vsh84ci1qa";
   };
 
   buildInputs = [
