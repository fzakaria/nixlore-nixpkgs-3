From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohomeconnect: 0.43.0 -> 0.45.11
Date: Fri, 01 Jan 2027 15:37:18 +0000
Message-ID: <610192.patch.5d06cb0abf16@nixpkgs.nixlore.dev>
In-Reply-To: <610192@nixpkgs.nixlore.dev>
References: <610192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610192/commits/5d06cb0abf1653f42a96ef3e21e5befbc8a4a3e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MartinHjelmare/aiohomeconnect/compare/v0.43.0...v0.45.11

Changelog: https://github.com/MartinHjelmare/aiohomeconnect/blob/v0.45.11/CHANGELOG.md
---
 pkgs/development/python-modules/aiohomeconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomeconnect/default.nix b/pkgs/development/python-modules/aiohomeconnect/default.nix
index 20df66893a06..0600bb25ca58 100644
--- a/pkgs/development/python-modules/aiohomeconnect/default.nix
+++ b/pkgs/development/python-modules/aiohomeconnect/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomeconnect";
-  version = "0.43.0";
+  version = "0.45.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MartinHjelmare";
     repo = "aiohomeconnect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bdvPYGHqi94BdHz8gwFkB6+Xw5PWMYAakOYEdXFZmMk=";
+    hash = "sha256-NYo7TSyG0B+18ygvWjXN68SHaCpYtxlUNCqssrzCYak=";
   };
 
   build-system = [ setuptools ];
