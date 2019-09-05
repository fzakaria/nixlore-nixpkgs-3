From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.python-jenkins: 1.4.0 -> 1.5.0
Date: Thu, 05 Sep 2019 18:42:56 +0000
Message-ID: <68161.patch.28159637df92@nixpkgs.nixlore.dev>
In-Reply-To: <68161@nixpkgs.nixlore.dev>
References: <68161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68161/commits/28159637df925597df1ca08ed57ed03c8413cd52
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-jenkins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix
index 9cd55757aac7..a2f3e3d349e3 100644
--- a/pkgs/development/python-modules/python-jenkins/default.nix
+++ b/pkgs/development/python-modules/python-jenkins/default.nix
@@ -14,11 +14,11 @@
 
 buildPythonPackage rec {
   pname = "python-jenkins";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1h14hfcwichmppbgxf1k8njw29hchpav1kj574b4lly3j0n2vnag";
+    sha256 = "145w5vri4lygz0pqjclibdw9h72vp86332pszsd5fj7wvz0zf48b";
   };
 
   buildInputs = [ mock ];
