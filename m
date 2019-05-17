From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pythonPackages.botocore: 1.12.96 -> 1.12.150
Date: Fri, 17 May 2019 13:10:23 +0000
Message-ID: <61633.patch.6efa24ee077a@nixpkgs.nixlore.dev>
In-Reply-To: <61633@nixpkgs.nixlore.dev>
References: <61633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61633/commits/6efa24ee077ab9fe5cf1d5b3d63b1c3210263e50
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 801977a96206..c90c17d41738 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -12,11 +12,11 @@
 
 buildPythonPackage rec {
   pname = "botocore";
-  version = "1.12.96"; # N.B: if you change this, change boto3 and awscli to a matching version
+  version = "1.12.150"; # N.B: if you change this, change boto3 and awscli to a matching version
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "55c1594041e6716847d5a8b38181e3cc44e245edbf4598ae2b99e3040073b2cf";
+    sha256 = "1xrbl9dfb65wpz7rq5n4j2qvb591z1ny5d1s6rn813ws96pl8bpq";
   };
 
   propagatedBuildInputs = [
