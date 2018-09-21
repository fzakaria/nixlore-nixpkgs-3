From: "Kevin Rauscher" <kevin.rauscher@tomahna.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-iris: 3.26.0 -> 3.26.1
Date: Fri, 21 Sep 2018 10:00:15 +0000
Message-ID: <47110.patch.f0e0c6d72e4e@nixpkgs.nixlore.dev>
In-Reply-To: <47110@nixpkgs.nixlore.dev>
References: <47110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47110/commits/f0e0c6d72e4e6460b45924ca2c0262f5be82492d
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/iris.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/iris.nix b/pkgs/applications/audio/mopidy/iris.nix
index ab9bfa26d0ab..88aa47169985 100644
--- a/pkgs/applications/audio/mopidy/iris.nix
+++ b/pkgs/applications/audio/mopidy/iris.nix
@@ -2,11 +2,11 @@
 
 pythonPackages.buildPythonApplication rec {
   pname = "Mopidy-Iris";
-  version = "3.26.0";
+  version = "3.26.1";
 
   src = pythonPackages.fetchPypi {
     inherit pname version;
-    sha256 = "0yd52dlm0qh3ycqxhxhiw52111wa87b7wlxbwdj5p9an5yqnkkvy";
+    sha256 = "0qa55mmkrig5jymhm0mrr9jvxzfb2j70b971big3ady038cqd6f5";
   };
 
   propagatedBuildInputs = [
