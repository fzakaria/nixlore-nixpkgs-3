From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygments: 2.21.0 -> 2.21.1
Date: Wed, 23 Dec 2026 10:52:42 +0000
Message-ID: <606350.patch.f0f70a7d3fa5@nixpkgs.nixlore.dev>
In-Reply-To: <606350@nixpkgs.nixlore.dev>
References: <606350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606350/commits/f0f70a7d3fa50eb075c5d085ffc91e912c02fe59
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pygments/pygments/releases/tag/2.21.1
Diff: https://github.com/pygments/pygments/compare/2.21.0...2.21.1

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/development/python-modules/pygments/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
index 4512f60d541a..84db5b0564ae 100644
--- a/pkgs/development/python-modules/pygments/default.nix
+++ b/pkgs/development/python-modules/pygments/default.nix
@@ -14,12 +14,12 @@
 let
   pygments = buildPythonPackage (finalAttrs: {
     pname = "pygments";
-    version = "2.21.0";
+    version = "2.21.1";
     pyproject = true;
 
     src = fetchPypi {
       inherit (finalAttrs) pname version;
-      hash = "sha256-YQynUcm8JJKzjrmjin+8k+27stcYLtrzTmauST3uXIw=";
+      hash = "sha256-U8b3TeAUGggqxDTiCLP0Z7RpiAS3W0Dl4VcPMxsEJD0=";
     };
 
     build-system = [ hatchling ];
