From: "Oliver Dunkl" <oliver.dunkl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-packages: pafy 0.4.2 -> 0.4.3
Date: Thu, 07 Jan 2016 12:03:29 +0000
Message-ID: <12204.patch.2c4fccc244fa@nixpkgs.nixlore.dev>
In-Reply-To: <12204@nixpkgs.nixlore.dev>
References: <12204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12204/commits/2c4fccc244fad79d91b1df7124598cc3f691a49d
X-GitHub-Login: odi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c805c7dd6831..d8feeb811a00 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22917,11 +22917,11 @@ in modules // {
 
   pafy = buildPythonPackage rec {
     name = "pafy-${version}";
-    version = "0.4.2";
+    version = "0.4.3";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/p/pafy/${name}.tar.gz";
-      sha256 = "140nacvyv1a2frvgygbpbsdpxjh82ysfmgp7jf2apn4x2gnkip59";
+      sha256 = "1la4nn4n66p6dmcf1dyxw7i5j0xprmq82gwmxjv1jjis7vsnk254";
     };
 
     propagatedBuildInputs = with self; [ youtube-dl ];
