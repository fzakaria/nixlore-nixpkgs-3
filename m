From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xlsx2csv: 0.8.7 -> 0.8.8
Date: Sat, 19 Dec 2026 21:13:40 +0000
Message-ID: <604800.patch.b20eadcfa0d3@nixpkgs.nixlore.dev>
In-Reply-To: <604800@nixpkgs.nixlore.dev>
References: <604800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604800/commits/b20eadcfa0d3fea584005072315150f7610e1a50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xlsx2csv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xlsx2csv/default.nix b/pkgs/development/python-modules/xlsx2csv/default.nix
index 433d85134c31..0b03661dc315 100644
--- a/pkgs/development/python-modules/xlsx2csv/default.nix
+++ b/pkgs/development/python-modules/xlsx2csv/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "xlsx2csv";
-  version = "0.8.7";
+  version = "0.8.8";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8QndlVZeAVz49DD0o3/TcfT/s4qVaj+Wm8PVMlWTr94=";
+    hash = "sha256-43kx/GzbRLtV/P6or/0ytLwA60yO7q2O4Y6OvaHsl9E=";
   };
 
   nativeBuildInputs = [
