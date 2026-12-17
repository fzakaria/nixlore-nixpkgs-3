From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydanfossair: 1.0.0 -> 1.1.0
Date: Thu, 17 Dec 2026 08:04:52 +0000
Message-ID: <603566.patch.e14b9deae1fd@nixpkgs.nixlore.dev>
In-Reply-To: <603566@nixpkgs.nixlore.dev>
References: <603566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603566/commits/e14b9deae1fd4e37db02351b135a6a958a4c5060
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JonasPed/pydanfoss-air/compare/v1.0.0...v1.1.0

Changelog: https://github.com/JonasPed/pydanfoss-air/releases/tag/v1.1.0
---
 pkgs/development/python-modules/pydanfossair/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydanfossair/default.nix b/pkgs/development/python-modules/pydanfossair/default.nix
index 607498a62b0d..3554e830654d 100644
--- a/pkgs/development/python-modules/pydanfossair/default.nix
+++ b/pkgs/development/python-modules/pydanfossair/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydanfossair";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JonasPed";
     repo = "pydanfoss-air";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BAzIUiYz5aI9aKbNBKcjq7jJIw06fzqFwKyTp77NLyE=";
+    hash = "sha256-XBQEjVG3QRVwY0OFxg/tKsZnT47bvdPNZAP4bMKrcDE=";
   };
 
   build-system = [ setuptools ];
