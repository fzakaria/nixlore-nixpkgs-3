From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added platforms and maintainers
Date: Thu, 27 Nov 2014 20:11:31 +0000
Message-ID: <5157.patch.647617885d57@nixpkgs.nixlore.dev>
In-Reply-To: <5157@nixpkgs.nixlore.dev>
References: <5157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5157/commits/647617885d57b658c041cd02feb8f6a5a655dd3c
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/sselp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/X11/sselp/default.nix b/pkgs/tools/X11/sselp/default.nix
index 3e47715a8c7b..6ef7128dd4ca 100644
--- a/pkgs/tools/X11/sselp/default.nix
+++ b/pkgs/tools/X11/sselp/default.nix
@@ -21,5 +21,7 @@ stdenv.mkDerivation rec {
     homepage = "http://tools.suckless.org/sselp";
     description = "Prints the X selection to stdout, usefull in scripts";
     license = stdenv.lib.licenses.mit;
+    maintainers = [stdenv.lib.maintainers.magnetophon ];
+    platforms = stdenv.lib.platforms.linux;
   };
 }
