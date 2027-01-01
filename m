From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.flake8-bugbear: 26.11.22 -> 26.12.23
Date: Fri, 01 Jan 2027 23:55:38 +0000
Message-ID: <610364.patch.a4fafd32d27d@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/a4fafd32d27d2ec88504095e483dbb4ec18277af
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8-bugbear/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-bugbear/default.nix b/pkgs/development/python-modules/flake8-bugbear/default.nix
index 094cd1a305cd..feb755233648 100644
--- a/pkgs/development/python-modules/flake8-bugbear/default.nix
+++ b/pkgs/development/python-modules/flake8-bugbear/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "flake8-bugbear";
-  version = "26.11.22";
+  version = "26.12.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "flake8-bugbear";
     tag = version;
-    hash = "sha256-PdpgX/RHySM2Dwk4qMxl7OW6SN8P7Ak/V0c9MOZAmUk=";
+    hash = "sha256-I71+qR49YGB+CpZZr6xN1ysUUvsKxrjQuC1rKrZVIPY=";
   };
 
   build-system = [ setuptools ];
