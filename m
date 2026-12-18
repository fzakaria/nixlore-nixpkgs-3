From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.node-semver: 0.9.1 -> 0.9.2
Date: Fri, 18 Dec 2026 23:02:59 +0000
Message-ID: <604439.patch.ac126340ab48@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/ac126340ab480c2090cff362e563ca1ca117f35f
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/node-semver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/node-semver/default.nix b/pkgs/development/python-modules/node-semver/default.nix
index a802c02e0ee9..2434801baa30 100644
--- a/pkgs/development/python-modules/node-semver/default.nix
+++ b/pkgs/development/python-modules/node-semver/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "node-semver";
-  version = "0.9.1";
+  version = "0.9.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "podhmo";
     repo = "python-node-semver";
     tag = version;
-    hash = "sha256-akeFBF0za4DjcYfR4/M06D5M19o+4xqfyuG74FPSDBU=";
+    hash = "sha256-Z7UU3UgoO1I7CWrbE9xfkOktYE2urDUmsInBz6cVyLk=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
