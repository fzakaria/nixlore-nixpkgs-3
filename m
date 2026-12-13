From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cloup: 4.0.0 -> 4.1.1
Date: Sun, 13 Dec 2026 07:34:44 +0000
Message-ID: <601725.patch.eb95b4b77eae@nixpkgs.nixlore.dev>
In-Reply-To: <601725@nixpkgs.nixlore.dev>
References: <601725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601725/commits/eb95b4b77eae74c025821fbb8f805c2645e0126b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cloup/default.nix b/pkgs/development/python-modules/cloup/default.nix
index d4c121f70ba9..99eb2a49fa26 100644
--- a/pkgs/development/python-modules/cloup/default.nix
+++ b/pkgs/development/python-modules/cloup/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cloup";
-  version = "4.0.0";
+  version = "4.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "janluke";
     repo = "cloup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sXJvGVw6TZoZ/tnalRDPyX9WN9GJg6PdiRYYRJYVMOE=";
+    hash = "sha256-DOv487LPqvgaMHoArS1Bkt3rNZWjisaN1k7z8VLqccc=";
   };
 
   build-system = [
