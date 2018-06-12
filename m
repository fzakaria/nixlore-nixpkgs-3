From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python: gevent: 1.2.2 -> 1.3.3
Date: Tue, 12 Jun 2018 17:03:08 +0000
Message-ID: <41894.patch.2da1d730ff02@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894/commits/2da1d730ff02414dce10b64f77a74047e3eeefe8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gevent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
index 6b94652402e3..5aea13ccdb53 100644
--- a/pkgs/development/python-modules/gevent/default.nix
+++ b/pkgs/development/python-modules/gevent/default.nix
@@ -2,12 +2,12 @@
 
 buildPythonPackage rec {
   pname = "gevent";
-  version = "1.2.2";
+  version = "1.3.3";
   name = pname + "-" + version;
 
   src = fetchurl {
     url = "mirror://pypi/g/gevent/${name}.tar.gz";
-    sha256 = "0bbbjvi423y9k9xagrcsimnayaqymg6f2dj76m9z3mjpkjpci4a7";
+    sha256 = "59465c7bce7671834f58b44ef62cd8626f1557a0e7e3de44a3b596056f8adc73";
   };
 
   buildInputs = [ libev ];
