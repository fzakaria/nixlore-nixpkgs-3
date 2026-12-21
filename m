From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyleri: 1.5.1 -> 1.5.2
Date: Mon, 21 Dec 2026 03:06:12 +0000
Message-ID: <605324.patch.92bbcfca7d4e@nixpkgs.nixlore.dev>
In-Reply-To: <605324@nixpkgs.nixlore.dev>
References: <605324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605324/commits/92bbcfca7d4e4d559a899e2c200024f5156358af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyleri/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyleri/default.nix b/pkgs/development/python-modules/pyleri/default.nix
index de4e474b6699..91947cf9e938 100644
--- a/pkgs/development/python-modules/pyleri/default.nix
+++ b/pkgs/development/python-modules/pyleri/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyleri";
-  version = "1.5.1";
+  version = "1.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cesbit";
     repo = "pyleri";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EmdQdUKFkt3sERU0Q4JOdoiFIvtRIRIl4V4BTId7Ngo=";
+    hash = "sha256-qHgTWrHb4+8dWgddBVC/s41p5h/1bNfmb8z33+5XIw8=";
   };
 
   build-system = [ setuptools ];
