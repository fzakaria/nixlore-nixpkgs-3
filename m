From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.12.27 -> 2026.12.29
Date: Tue, 29 Dec 2026 21:47:25 +0000
Message-ID: <609146.patch.1588ace8cfb6@nixpkgs.nixlore.dev>
In-Reply-To: <609146@nixpkgs.nixlore.dev>
References: <609146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609146/commits/1588ace8cfb6f23dec5bf3779bc690db3744c2aa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.12.27...2026.12.29

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.12.29
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 73d3b204fe44..569f7b01e956 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.12.27";
+  version = "2026.12.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-Q+WLYn6JY7iGRudipv8WN8G6H5ftXHCUJosBo17bN5Q=";
+    hash = "sha256-kH9jBxqseRT+liFiD3tQIEypJBpIC+oCz4/E/NJE5iQ=";
   };
 
   build-system = [ hatchling ];
