From: =?utf-8?q?Johannes_L=C3=B6tzsch?= <git@johannesloetzsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.pip: 18.0 -> 18.1
Date: Fri, 05 Oct 2018 19:35:02 +0000
Message-ID: <47927.patch.bc513ff6afd7@nixpkgs.nixlore.dev>
In-Reply-To: <47927@nixpkgs.nixlore.dev>
References: <47927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47927/commits/bc513ff6afd7fe17b301c27f96931345e6ebf251
X-GitHub-Login: johannesloetzsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index f5732d2cb953..0b05fc9b40c0 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -10,11 +10,11 @@
 
 buildPythonPackage rec {
   pname = "pip";
-  version = "18.0";
+  version = "18.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "a0e11645ee37c90b40c46d607070c4fd583e2cd46231b1c06e389c5e814eed76";
+    sha256 = "188fclay154s520n43s7cxxlhdaiysvxf19zk8vr1xbyjyyr58n0";
   };
 
   # pip detects that we already have bootstrapped_pip "installed", so we need
