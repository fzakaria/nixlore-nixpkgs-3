From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python: gunicorn: 19.7.1 -> 19.8.1
Date: Tue, 12 Jun 2018 17:03:16 +0000
Message-ID: <41894.patch.d58135cffac4@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894/commits/d58135cffac4ea46377b7ff035a157c449ae6e46
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gunicorn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gunicorn/default.nix b/pkgs/development/python-modules/gunicorn/default.nix
index 89af8596edbc..30fbbc519246 100644
--- a/pkgs/development/python-modules/gunicorn/default.nix
+++ b/pkgs/development/python-modules/gunicorn/default.nix
@@ -3,12 +3,12 @@
 
 buildPythonPackage rec {
   pname = "gunicorn";
-  version = "19.7.1";
+  version = "19.8.1";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "mirror://pypi/g/gunicorn/${name}.tar.gz";
-    sha256 = "eee1169f0ca667be05db3351a0960765620dad53f53434262ff8901b68a1b622";
+    sha256 = "bc59005979efb6d2dd7d5ba72d99f8a8422862ad17ff3a16e900684630dd2a10";
   };
 
   buildInputs = [ pytest mock pytestcov coverage ];
