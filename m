From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.teslajsonpy: 3.14.1 -> 3.15.0
Date: Mon, 14 Dec 2026 20:27:18 +0000
Message-ID: <602468.patch.6871f55e9c93@nixpkgs.nixlore.dev>
In-Reply-To: <602468@nixpkgs.nixlore.dev>
References: <602468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602468/commits/6871f55e9c9312b78590cff58d464ee3fe5eed61
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zabuldon/teslajsonpy/compare/v3.14.1...v3.15.0

Changelog: https://github.com/zabuldon/teslajsonpy/releases/tag/v3.15.0
---
 pkgs/development/python-modules/teslajsonpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/teslajsonpy/default.nix b/pkgs/development/python-modules/teslajsonpy/default.nix
index 9be14bc5c434..b877e45c7e40 100644
--- a/pkgs/development/python-modules/teslajsonpy/default.nix
+++ b/pkgs/development/python-modules/teslajsonpy/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "teslajsonpy";
-  version = "3.14.1";
+  version = "3.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zabuldon";
     repo = "teslajsonpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EyyDyRoenKY1ZaPGyQz9WwRYWKRbthrNCdq+ms9LNNU=";
+    hash = "sha256-hPb39qaFUZbUmUfyDvsIagu7WxKZaL138uDj1S6eWGw=";
   };
 
   build-system = [ poetry-core ];
