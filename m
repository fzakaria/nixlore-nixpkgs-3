From: "Tomoya Tabuchi" <t@tomoyat1.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telepresence: 0.101 -> 0.104
Date: Tue, 04 Feb 2020 11:53:59 +0000
Message-ID: <79216.patch.71d4420e208c@nixpkgs.nixlore.dev>
In-Reply-To: <79216@nixpkgs.nixlore.dev>
References: <79216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79216/commits/71d4420e208c2db1085971990c00c34238f47298
X-GitHub-Login: tomoyat1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump telepresence to 0.104, which contains bug fixes.
---
 pkgs/tools/networking/telepresence/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
index e6d427b2bcb9..697c33957a3d 100644
--- a/pkgs/tools/networking/telepresence/default.nix
+++ b/pkgs/tools/networking/telepresence/default.nix
@@ -17,13 +17,13 @@ let
   });
 in pythonPackages.buildPythonPackage rec {
   pname = "telepresence";
-  version = "0.101";
+  version = "0.104";
 
   src = fetchFromGitHub {
     owner = "datawire";
     repo = "telepresence";
     rev = version;
-    sha256 = "1rxq22vcrw29682g7pdcwcjyifcg61z8y4my1di7yw731aldk274";
+    sha256 = "0fccbd54ryd9rcbhfh5lx8qcc3kx3k9jads918rwnzwllqzjf7sg";
   };
 
   buildInputs = [ makeWrapper ];
