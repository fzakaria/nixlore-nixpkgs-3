From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.openccu-loom-client: 2026.11.15 -> 2026.12.13
Date: Thu, 24 Dec 2026 23:04:06 +0000
Message-ID: <607080.patch.66813555d3c9@nixpkgs.nixlore.dev>
In-Reply-To: <607080@nixpkgs.nixlore.dev>
References: <607080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607080/commits/66813555d3c94035d3b77cc1c580a2b903641886
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-client/compare/2026.11.15...2026.12.13

Changelog: https://github.com/SukramJ/openccu-loom-client/blob/2026.12.13/changelog.md
---
 .../python-modules/openccu-loom-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
index 7cf203821e0c..fa5415914490 100644
--- a/pkgs/development/python-modules/openccu-loom-client/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-client";
-  version = "2026.11.15";
+  version = "2026.12.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "openccu-loom-client";
     tag = finalAttrs.version;
-    hash = "sha256-+h5qZRFE0TbT0fzrl/D3G+thHmsxwkx0EtLqltiLan4=";
+    hash = "sha256-EXHvoNfTBSlc4mKpeXF305NRe3B6MPDylTH6oIphBHo=";
   };
 
   build-system = [ setuptools ];
