From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mopidy-iris: 3.0.0 -> 3.0.3
Date: Sun, 11 Jun 2017 15:15:33 +0000
Message-ID: <26518.patch.82b99d30b9f5@nixpkgs.nixlore.dev>
In-Reply-To: <26518@nixpkgs.nixlore.dev>
References: <26518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26518/commits/82b99d30b9f51d396b5afe1b46b4ef905066e01a
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy-iris/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy-iris/default.nix b/pkgs/applications/audio/mopidy-iris/default.nix
index 4fd6073fca31..d2ba955f9fb7 100644
--- a/pkgs/applications/audio/mopidy-iris/default.nix
+++ b/pkgs/applications/audio/mopidy-iris/default.nix
@@ -2,12 +2,12 @@
 
 pythonPackages.buildPythonApplication rec {
   name = "mopidy-iris-${version}";
-  version = "3.0.0";
+  version = "3.0.3";
 
   src = pythonPackages.fetchPypi {
     inherit version;
     pname = "Mopidy-Iris";
-    sha256 = "0k5854f7r5mmbaw0q5b99jkgnpvmlwi2srdzdvydlysih5zwywrk";
+    sha256 = "1j8zrkvgs2f6jcqf1sn79afiirk5plfrkychlzcwqrxix293ngjr";
   };
 
   propagatedBuildInputs = [
