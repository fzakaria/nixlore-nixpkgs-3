From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] bsddb3: update from 6.0.1 to 6.1.0
Date: Mon, 17 Nov 2014 18:25:59 +0000
Message-ID: <5019.patch.88ea3e8c4849@nixpkgs.nixlore.dev>
In-Reply-To: <5019@nixpkgs.nixlore.dev>
References: <5019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5019/commits/88ea3e8c484961830715ee596d3b8149206201c7
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bsddb3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
index 574796e2c681..bd5b953f048a 100644
--- a/pkgs/development/python-modules/bsddb3/default.nix
+++ b/pkgs/development/python-modules/bsddb3/default.nix
@@ -1,10 +1,10 @@
 {stdenv, fetchurl, python, db}:
 
 stdenv.mkDerivation rec {
-  name = "bsddb3-6.0.1";
+  name = "bsddb3-6.1.0";
   src = fetchurl {
     url = "https://pypi.python.org/packages/source/b/bsddb3/${name}.tar.gz";
-    md5 = "2b22ab1b4d896961c30e4106660e9139";
+    sha256 = "05gx3rfgq1qrgdmpd6hri6y5l97bh1wczvb6x853jchwi7in6cdi";
   };
   buildInputs = [python];
   buildPhase = "true";
