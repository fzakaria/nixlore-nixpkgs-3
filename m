From: "William Casarin" <bill@casarin.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-utils: 1.1.0-rc3p7 -> 1.1.0-rc3p36
Date: Mon, 14 Sep 2015 08:03:15 +0000
Message-ID: <9851.patch.5fba91b9e968@nixpkgs.nixlore.dev>
In-Reply-To: <9851@nixpkgs.nixlore.dev>
References: <9851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9851/commits/5fba91b9e968be48d0116d2dad63a73aaf4e3065
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xdg-utils/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index 170539b3805c..7b56faea20c7 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -15,12 +15,12 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "xdg-utils-1.1.0-rc3p7";
+  name = "xdg-utils-1.1.0-rc3p36";
 
   src = fetchzip {
     name = "${name}.tar.gz";
-    url = "http://cgit.freedesktop.org/xdg/xdg-utils/snapshot/e8ee3b18d16e4.tar.gz";
-    sha256 = "1hz6rv45blcii1a8n1j45rg8vzm98vh4fvlca3zmay1kp57yr4jl";
+    url = "http://cgit.freedesktop.org/xdg/xdg-utils/snapshot/3bfe91b7eaee40bb1bb7cc7a3b3cae982c282fa8.tar.gz";
+    sha256 = "1llf9vl0qicsbaj9pw87xwa27v68sv4s41z7qqj7wq85n3jdd2db";
   };
 
   # just needed when built from git
