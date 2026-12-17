From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.adext: 0.4.8 -> 0.4.9
Date: Thu, 17 Dec 2026 08:25:17 +0000
Message-ID: <603571.patch.5f4ee093ba1a@nixpkgs.nixlore.dev>
In-Reply-To: <603571@nixpkgs.nixlore.dev>
References: <603571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603571/commits/5f4ee093ba1a48516da3380a67bb656a08b19139
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217082517.sjx0ZweNyhjuaXFXYej-YLi4mKbwdxLyZmN8X3cDcbs@z>

Changelog: https://github.com/ajschmidt8/adext/releases/tag/v0.4.9
---
 pkgs/development/python-modules/adext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adext/default.nix b/pkgs/development/python-modules/adext/default.nix
index afbfa5317342..2c4711e1bbd5 100644
--- a/pkgs/development/python-modules/adext/default.nix
+++ b/pkgs/development/python-modules/adext/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "adext";
-  version = "0.4.8";
+  version = "0.4.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ajschmidt8";
     repo = "adext";
     tag = "v${version}";
-    hash = "sha256-2jhMlEMEVDY/LJPH+pr+hmPGq1ygth7DlBY26LqBX7w=";
+    hash = "sha256-ZGAVeE7p6wiwFwB1vt3gtuTVRaQgH76b6+4WOUPeT1I=";
   };
 
   build-system = [ setuptools-scm ];
