From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fava-dashboards: 2.1.0 -> 2.1.1
Date: Wed, 30 Dec 2026 16:02:00 +0000
Message-ID: <609485.patch.60bb981e2db6@nixpkgs.nixlore.dev>
In-Reply-To: <609485@nixpkgs.nixlore.dev>
References: <609485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609485/commits/60bb981e2db62c21a4c1d1cefe7f46437678cffb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fava-dashboards/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fava-dashboards/default.nix b/pkgs/development/python-modules/fava-dashboards/default.nix
index 7aa064d6944a..19041c863e65 100644
--- a/pkgs/development/python-modules/fava-dashboards/default.nix
+++ b/pkgs/development/python-modules/fava-dashboards/default.nix
@@ -12,14 +12,14 @@
 }:
 buildPythonPackage rec {
   pname = "fava-dashboards";
-  version = "2.1.0";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andreasgerstmayr";
     repo = "fava-dashboards";
     tag = "v${version}";
-    hash = "sha256-rzJ1pXRu0fuJx9JJVgarGvgobqeE6vKaPgUnp6H5DLI=";
+    hash = "sha256-dqaIggI7j0hnrCKBFIV57JrPiM0WHOWSGpDyZ5R2Sho=";
   };
 
   build-system = [
