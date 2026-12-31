From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elkm1-lib: 2.2.17 -> 2.2.18
Date: Thu, 31 Dec 2026 16:03:56 +0000
Message-ID: <609877.patch.61a1a68096cb@nixpkgs.nixlore.dev>
In-Reply-To: <609877@nixpkgs.nixlore.dev>
References: <609877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609877/commits/61a1a68096cbe9cc0026bdf4656d6552d5724cf6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gwww/elkm1/compare/2.2.17...2.2.18

Changelog: https://github.com/gwww/elkm1/blob/2.2.18/CHANGELOG.md
---
 pkgs/development/python-modules/elkm1-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elkm1-lib/default.nix b/pkgs/development/python-modules/elkm1-lib/default.nix
index 66f53d75bb68..6cce72f1b77c 100644
--- a/pkgs/development/python-modules/elkm1-lib/default.nix
+++ b/pkgs/development/python-modules/elkm1-lib/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elkm1-lib";
-  version = "2.2.17";
+  version = "2.2.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gwww";
     repo = "elkm1";
     tag = finalAttrs.version;
-    hash = "sha256-bVJtQNlNZXEo6Ey5AxYWod3B8DXNyz/uOFiUuSCaOMw=";
+    hash = "sha256-wbLbGwB/zcqwpPghS4/Rrxxh4ySIpksD9FhW1yzQuRc=";
   };
 
   build-system = [ hatchling ];
