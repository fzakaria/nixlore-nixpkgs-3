From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.succulent: 0.6.0 -> 0.6.1
Date: Sat, 19 Dec 2026 03:33:56 +0000
Message-ID: <604506.patch.cfa5fa504de0@nixpkgs.nixlore.dev>
In-Reply-To: <604506@nixpkgs.nixlore.dev>
References: <604506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604506/commits/cfa5fa504de0a6f7e7fa150136da9c934735c170
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/succulent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/succulent/default.nix b/pkgs/development/python-modules/succulent/default.nix
index 70b5057e8380..7b1a35176c7c 100644
--- a/pkgs/development/python-modules/succulent/default.nix
+++ b/pkgs/development/python-modules/succulent/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "succulent";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firefly-cpp";
     repo = "succulent";
     tag = version;
-    hash = "sha256-qxQ8N2OynF6E/BozY98xzEPSuYNqBy/UnzI/VeQJ5Es=";
+    hash = "sha256-+dTvNA86FvgSYxABNNDZoJb8p4qT1LVonVC4F+yA1FA=";
   };
 
   pythonRelaxDeps = [
