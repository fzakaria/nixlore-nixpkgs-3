From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] python-dateutil: 2.6.0 -> 2.6.1
Date: Fri, 01 Sep 2017 16:39:47 +0000
Message-ID: <28858.patch.04371954525e@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/04371954525e97bdae3995565ee14dcf6430a0b0
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dateutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dateutil/default.nix b/pkgs/development/python-modules/dateutil/default.nix
index c814b82dad01..2510057100a8 100644
--- a/pkgs/development/python-modules/dateutil/default.nix
+++ b/pkgs/development/python-modules/dateutil/default.nix
@@ -2,11 +2,11 @@
 buildPythonPackage rec {
   pname = "dateutil";
   name = "${pname}-${version}";
-  version = "2.6.0";
+  version = "2.6.1";
 
   src = fetchurl {
     url = "mirror://pypi/p/python-dateutil/python-${name}.tar.gz";
-    sha256 = "1lhq0hxjc3cfha101q02ld5ijlpfyjn2w1yh7wvpiy367pgzi8k2";
+    sha256 = "1jkahssf0ir5ssxc3ydbp8cpv77limn8d4s77szb2nrgl2r3h749";
   };
 
   propagatedBuildInputs = [ six ];
