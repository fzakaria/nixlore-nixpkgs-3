From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] jsonschema: 2.5.1 -> 2.6.0
Date: Fri, 01 Sep 2017 16:39:54 +0000
Message-ID: <28858.patch.892b4f7de7c2@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/892b4f7de7c215826841425dcb1fdc3a108393c6
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 809eac82ef53..09f22d7b15a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9958,12 +9958,12 @@ in {
   };
 
   jsonschema = buildPythonPackage (rec {
-    version = "2.5.1";
+    version = "2.6.0";
     name = "jsonschema-${version}";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/j/jsonschema/jsonschema-${version}.tar.gz";
-      sha256 = "0hddbqjm4jq63y8jf44nswina1crjs16l9snb6m3vvgyg31klrrn";
+      sha256 = "00kf3zmpp9ya4sydffpifn0j0mzm342a2vzh82p6r0vh10cg7xbg";
     };
 
     buildInputs = with self; [ nose mock vcversioner ];
