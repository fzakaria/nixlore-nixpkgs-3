From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.f90nml: 1.5 -> 1.6
Date: Tue, 29 Dec 2026 21:29:53 +0000
Message-ID: <609132.patch.f5c160cd2277@nixpkgs.nixlore.dev>
In-Reply-To: <609132@nixpkgs.nixlore.dev>
References: <609132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609132/commits/f5c160cd227743be35594e67daba8f40f160b294
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/f90nml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/f90nml/default.nix b/pkgs/development/python-modules/f90nml/default.nix
index a69726fa9688..9c78f16c8851 100644
--- a/pkgs/development/python-modules/f90nml/default.nix
+++ b/pkgs/development/python-modules/f90nml/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "f90nml";
-  version = "1.5";
+  version = "1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marshallward";
     repo = "f90nml";
     rev = "v" + version;
-    hash = "sha256-AtFyHCbt74246uFBhDjw144CfxVq8r7fsgDC36plz+I=";
+    hash = "sha256-hpem3s1ZtREdKirs0w3wENReqs26ZH0sA4owPUjEsxo=";
   };
 
   build-system = [ setuptools-scm ];
