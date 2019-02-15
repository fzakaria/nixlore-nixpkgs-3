From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python: prettytable: 0.7.2 -> 7
Date: Fri, 15 Feb 2019 12:37:12 +0000
Message-ID: <55826.patch.387bfdc0a26d@nixpkgs.nixlore.dev>
In-Reply-To: <55826@nixpkgs.nixlore.dev>
References: <55826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55826/commits/387bfdc0a26d27a0b93e8bc59acefb79ee8be43c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prettytable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prettytable/default.nix b/pkgs/development/python-modules/prettytable/default.nix
index be0fb7e4023a..eb91e589017e 100644
--- a/pkgs/development/python-modules/prettytable/default.nix
+++ b/pkgs/development/python-modules/prettytable/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "prettytable";
-  version = "0.7.2";
+  version = "7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1ndckiniasacfqcdafzs04plskrcigk7vxprr2y34jmpkpf60m1d";
+    sha256 = "7b5df88a819145657ae64cab4bc32dd19dce16ed1263584b08f4c5199443b80d";
   };
 
   buildInputs = [ glibcLocales ];
