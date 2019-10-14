From: "root" <francesco.carzaniga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dask: 2.2.0->2.5.2
Date: Mon, 14 Oct 2019 20:36:22 +0000
Message-ID: <71141.patch.d4e8670489a9@nixpkgs.nixlore.dev>
In-Reply-To: <71141@nixpkgs.nixlore.dev>
References: <71141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71141/commits/d4e8670489a93ec3d2e8c28620db9f2535d7872a
X-GitHub-Login: francescocarzaniga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index ba8c06f73f2e..5f3eff16c666 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "dask";
-  version = "2.2.0";
+  version = "2.5.2";
 
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0wkiqkckwy7fv6m86cs3m3g6jdikkkw84ki9hiwp60xpk5xngnf0";
+    sha256 = "21a228d6f7d1506cd032161670483dd1f119820a9be879a95aebb284b425c843";
   };
 
   checkInputs = [ pytest ];
