From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.materialyoucolor: 3.0.4 -> 3.1.2
Date: Tue, 24 Nov 2026 21:01:44 +0000
Message-ID: <592703.patch.5fed3762f9b3@nixpkgs.nixlore.dev>
In-Reply-To: <592703@nixpkgs.nixlore.dev>
References: <592703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592703/commits/5fed3762f9b3ccf779696b17702ea7d08981adf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/materialyoucolor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/materialyoucolor/default.nix b/pkgs/development/python-modules/materialyoucolor/default.nix
index 222a04bc67e9..87a655393e49 100644
--- a/pkgs/development/python-modules/materialyoucolor/default.nix
+++ b/pkgs/development/python-modules/materialyoucolor/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "materialyoucolor";
-  version = "3.0.4";
+  version = "3.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "T-Dynamos";
     repo = "materialyoucolor-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F4Tl9MBf41K5y1wmuCcDIqGU/vuspRGuiX/47CBl6FQ=";
+    hash = "sha256-iqEizUHOWsmnO3coM5T21bbWHUbBI/gVkQXif9SNjdo=";
   };
 
   build-system = [
