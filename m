From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python: pyinsane2: 2.0.10 -> 2.0.13
Date: Mon, 12 Nov 2018 13:19:29 +0000
Message-ID: <50269.patch.f972741288e2@nixpkgs.nixlore.dev>
In-Reply-To: <50269@nixpkgs.nixlore.dev>
References: <50269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50269/commits/f972741288e22ffdc1951dca46f39252f2b944ec
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyinsane2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyinsane2/default.nix b/pkgs/development/python-modules/pyinsane2/default.nix
index cf44538b746b..8f96ebe915a6 100644
--- a/pkgs/development/python-modules/pyinsane2/default.nix
+++ b/pkgs/development/python-modules/pyinsane2/default.nix
@@ -8,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "pyinsane2";
-  version = "2.0.10";
+  version = "2.0.13";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "00d1wqb3w9bn1rxb2dwmdqbar2lr96izq855l5vzprc17dkgip3j";
+    sha256 = "0d519531d552e4512776225eb400a6a4a9bfc83a08918ec7fea19cb2fa7ec4ee";
   };
 
   # This is needed by setup.py regardless of whether tests are enabled.
