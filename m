From: "Andrew R. M" <nixy@nixy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.rply: 0.7.4 -> 0.7.5
Date: Wed, 01 Nov 2017 09:55:38 +0000
Message-ID: <31079.patch.6743ff237983@nixpkgs.nixlore.dev>
In-Reply-To: <31079@nixpkgs.nixlore.dev>
References: <31079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31079/commits/6743ff237983e1ca6d57dc9689fcf15b70ba714c
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rply/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rply/default.nix b/pkgs/development/python-modules/rply/default.nix
index 8dee7bcff2eb..91f802912143 100644
--- a/pkgs/development/python-modules/rply/default.nix
+++ b/pkgs/development/python-modules/rply/default.nix
@@ -3,11 +3,11 @@
 buildPythonPackage rec {
   pname = "rply";
   name = "${pname}-${version}";
-  version = "0.7.4";
+  version = "0.7.5";
 
   src = fetchurl {
     url = "mirror://pypi/r/rply/${name}.tar.gz";
-    sha256 = "12rp1d9ba7nvd5rhaxi6xzx1rm67r1k1ylsrkzhpwnphqpb06cvj";
+    sha256 = "0lv428895zxsz43968qx0q9bimwqnfykndz4dpjbq515w2gvzhjh";
   };
 
   buildInputs = [ appdirs ];
