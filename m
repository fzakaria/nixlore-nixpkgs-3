From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mopidy-iris: 2.14.3 -> 3.0.0
Date: Sun, 11 Jun 2017 15:15:32 +0000
Message-ID: <26518.patch.7bb9eb73cb75@nixpkgs.nixlore.dev>
In-Reply-To: <26518@nixpkgs.nixlore.dev>
References: <26518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26518/commits/7bb9eb73cb758caa3ad7978943b129c329d8f70e
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy-iris/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy-iris/default.nix b/pkgs/applications/audio/mopidy-iris/default.nix
index 07c0da471317..4fd6073fca31 100644
--- a/pkgs/applications/audio/mopidy-iris/default.nix
+++ b/pkgs/applications/audio/mopidy-iris/default.nix
@@ -2,12 +2,12 @@
 
 pythonPackages.buildPythonApplication rec {
   name = "mopidy-iris-${version}";
-  version = "2.14.3";
+  version = "3.0.0";
 
   src = pythonPackages.fetchPypi {
     inherit version;
     pname = "Mopidy-Iris";
-    sha256 = "04vxjn0jx6im3cay54dj1bhfiac2mxn2f96lj5450h8s30ah5xz3";
+    sha256 = "0k5854f7r5mmbaw0q5b99jkgnpvmlwi2srdzdvydlysih5zwywrk";
   };
 
   propagatedBuildInputs = [
