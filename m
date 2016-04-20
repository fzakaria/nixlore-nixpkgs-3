From: "Micxjo Funkcio" <micxjo@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcomix: 1.01 -> 1.2.1
Date: Wed, 20 Apr 2016 03:57:42 +0000
Message-ID: <14838.patch.bbc7a80619bc@nixpkgs.nixlore.dev>
In-Reply-To: <14838@nixpkgs.nixlore.dev>
References: <14838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14838/commits/bbc7a80619bcbc03f08cec1e7c5708c2deeda9a9
X-GitHub-Login: micxjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/mcomix/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/mcomix/default.nix b/pkgs/applications/graphics/mcomix/default.nix
index 39d17a32eec3..88f3937335ba 100644
--- a/pkgs/applications/graphics/mcomix/default.nix
+++ b/pkgs/applications/graphics/mcomix/default.nix
@@ -2,11 +2,12 @@
 
 buildPythonApplication rec {
     namePrefix = "";
-    name = "mcomix-1.01";
+    name = "mcomix-${version}";
+    version = "1.2.1";
 
     src = fetchurl {
       url = "mirror://sourceforge/mcomix/${name}.tar.bz2";
-      sha256 = "0k3pqbvk08kb1nr0qldaj9bc7ca6rvcycgfi2n7gqmsirq5kscys";
+      sha256 = "0fzsf9pklhfs1rzwzj64c0v30b74nk94p93h371rpg45qnfiahvy";
     };
 
     propagatedBuildInputs = with python27Packages; [ pygtk pillow sqlite3 ];
