From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.build: 1.5.1 -> 1.6.1
Date: Thu, 24 Dec 2026 09:42:25 +0000
Message-ID: <606832.patch.d4e89000f702@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/d4e89000f7023a89af68a3ff65ffb923965d395b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094225.J4wVIoVB-NUnCkEaJv8TwCyhZeTRJLcrI44BgY4imq4@z>

https://github.com/pypa/build/blob/1.6.1/CHANGELOG.rst

(cherry picked from commit 6ceb9265818d7002ad883dd942ae9bb6b31ea01b)
---
 pkgs/development/python-modules/build/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/build/default.nix b/pkgs/development/python-modules/build/default.nix
index a422cbfd6dd0..927cd80af263 100644
--- a/pkgs/development/python-modules/build/default.nix
+++ b/pkgs/development/python-modules/build/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "build";
-  version = "1.5.1";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "build";
     tag = version;
-    hash = "sha256-vm47wuSEKfU4CjonokylTyGe62jGS/5m2dhLKhY5TPc=";
+    hash = "sha256-gzNjBVxt2x1qeNyPfJ+thp33/AYyyxAri+Pcd+UVow4=";
   };
 
   build-system = [ flit-core ];
