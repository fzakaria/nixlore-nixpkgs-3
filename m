From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-tado: 0.18.16 -> 0.18.18
Date: Thu, 24 Dec 2026 20:02:05 +0000
Message-ID: <607013.patch.09ef3ca60ca6@nixpkgs.nixlore.dev>
In-Reply-To: <607013@nixpkgs.nixlore.dev>
References: <607013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607013/commits/09ef3ca60ca65b25ac9a121eb728b3b1f9303457
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-tado/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
index 90cba957bc02..71a448de4d4d 100644
--- a/pkgs/development/python-modules/python-tado/default.nix
+++ b/pkgs/development/python-modules/python-tado/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-tado";
-  version = "0.18.16";
+  version = "0.18.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wmalgadey";
     repo = "PyTado";
     tag = finalAttrs.version;
-    hash = "sha256-jHPTu0/DYJXbSqiJXQzmiK6gmtJf88Y0BV1wj/X+qpc=";
+    hash = "sha256-PHwY5ojeohSBOFghtizWdTrAYX3PeG2dfsvX/78w3h8=";
   };
 
   build-system = [ setuptools ];
