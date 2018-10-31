From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libversion: 1.0.0 -> 1.1.2
Date: Wed, 31 Oct 2018 03:15:11 +0000
Message-ID: <49502.patch.de9f2563291d@nixpkgs.nixlore.dev>
In-Reply-To: <49502@nixpkgs.nixlore.dev>
References: <49502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49502/commits/de9f2563291dd6a5bb3f6eec6561224937130677
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libversion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libversion/default.nix b/pkgs/development/python-modules/libversion/default.nix
index 75e55944e987..13d4d0de38ec 100644
--- a/pkgs/development/python-modules/libversion/default.nix
+++ b/pkgs/development/python-modules/libversion/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "libversion";
-  version = "1.0.0";
+  version = "1.1.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "18hhn7b7458lybs8z8ckh0idm7a2g4c4b5v2p9rr0lb618rchvds";
+    sha256 = "2c95ea0c0c584609b8422833b5f196b4325afdbcba8a3e3edf24cb5eae6c0a10";
   };
 
   nativeBuildInputs = [ pkgconfig ];
