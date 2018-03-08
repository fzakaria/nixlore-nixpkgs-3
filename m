From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.daphne: 2.0.3 -> 2.1.0
Date: Thu, 08 Mar 2018 22:51:15 +0000
Message-ID: <36579.patch.42d7c11cd5c3@nixpkgs.nixlore.dev>
In-Reply-To: <36579@nixpkgs.nixlore.dev>
References: <36579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36579/commits/42d7c11cd5c3acfeb5d4f92ec12f800217a1562a
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daphne/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/daphne/default.nix b/pkgs/development/python-modules/daphne/default.nix
index 86b00ca74085..d90804733ba3 100644
--- a/pkgs/development/python-modules/daphne/default.nix
+++ b/pkgs/development/python-modules/daphne/default.nix
@@ -4,11 +4,11 @@
 buildPythonPackage rec {
   pname = "daphne";
   name = "${pname}-${version}";
-  version = "2.0.3";
+  version = "2.1.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "bb2075ce35ca00f2e5440cc034dfebd5c00d346de62ea45f099db089b868c31f";
+    sha256 = "13jv8jn8nf522smwpqdy4lq6cpd06fcgwvgl67i622rid51fj5gb";
   };
 
   buildInputs = [ hypothesis ];
