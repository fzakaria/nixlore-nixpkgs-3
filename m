From: "Adam Russell" <adamlr6+pub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playonlinux: 4.2.8 -> 4.2.9
Date: Sat, 12 Sep 2015 04:33:30 +0000
Message-ID: <9812.patch.925233917f44@nixpkgs.nixlore.dev>
In-Reply-To: <9812@nixpkgs.nixlore.dev>
References: <9812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9812/commits/925233917f447381a233ba09601eb2e663d2ba53
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/playonlinux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/playonlinux/default.nix b/pkgs/applications/misc/playonlinux/default.nix
index a8f831fca64d..b39eeac68789 100644
--- a/pkgs/applications/misc/playonlinux/default.nix
+++ b/pkgs/applications/misc/playonlinux/default.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   name = "playonlinux-${version}";
-  version = "4.2.8";
+  version = "4.2.9";
 
   src = fetchurl {
     url = "https://www.playonlinux.com/script_files/PlayOnLinux/${version}/PlayOnLinux_${version}.tar.gz";
-    sha256 = "2ae8d5132706f3c697d0a53573c5835938dd042b620eb76790181b285797985c";
+    sha256 = "89bb0fd7cce8cf598ebf38cad716b8587eaca5b916d54386fb24b3ff66b48624";
   };
 
   nativeBuildInputs = [ makeWrapper ];
