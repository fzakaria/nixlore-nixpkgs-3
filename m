From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiotractive: 2.1.1 -> 2.1.2
Date: Thu, 17 Dec 2026 08:35:45 +0000
Message-ID: <603583.patch.b717df8dcc1c@nixpkgs.nixlore.dev>
In-Reply-To: <603583@nixpkgs.nixlore.dev>
References: <603583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603583/commits/b717df8dcc1cc4a38059fb2215bf852f78221293
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zhulik/aiotractive/compare/v2.1.1...v2.1.2

Changelog: https://github.com/zhulik/aiotractive/releases/tag/v2.1.2
---
 pkgs/development/python-modules/aiotractive/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiotractive/default.nix b/pkgs/development/python-modules/aiotractive/default.nix
index 91d246785742..3f836737a0da 100644
--- a/pkgs/development/python-modules/aiotractive/default.nix
+++ b/pkgs/development/python-modules/aiotractive/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiotractive";
-  version = "2.1.1";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zhulik";
     repo = "aiotractive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EMl3pOb3LIoONpQhhNa0DtGGu6r8OGNMGbEfoSWhNYc=";
+    hash = "sha256-hvr9djjcJRHHqqwN9rQteqRAtwy8DpntC38VXuieDnI=";
   };
 
   build-system = [ setuptools ];
