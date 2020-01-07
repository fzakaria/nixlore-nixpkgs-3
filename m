From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.pyspf: 2.0.13 -> 2.0.14
Date: Tue, 07 Jan 2020 09:44:20 +0000
Message-ID: <77204.patch.229a1e379551@nixpkgs.nixlore.dev>
In-Reply-To: <77204@nixpkgs.nixlore.dev>
References: <77204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77204/commits/229a1e3795514ce42f4cbc2cf48f3caa8d76061d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyspf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyspf/default.nix b/pkgs/development/python-modules/pyspf/default.nix
index 0ba230075f9a..ecd72317b7bc 100644
--- a/pkgs/development/python-modules/pyspf/default.nix
+++ b/pkgs/development/python-modules/pyspf/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "pyspf";
-  version = "2.0.13"; # version 2.0.13 should not be used, see #72791
+  version = "2.0.14"; # version 2.0.14 should not be used, see #72791
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "62dc1be39519e343202d480da7ef93d834b5a50cd4f217bef9335ed15292929b";
+    sha256 = "11ki6ky5fk6kzh8ykd1xy1ryv1hn4l303bxnmwx1g450pl0yz9sp";
   };
 
   propagatedBuildInputs = [ pydns ];
