From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.pyscreeze: fix version mismatch
Date: Mon, 28 Dec 2026 00:55:06 +0000
Message-ID: <608285.patch.48889a166acb@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/48889a166acbacc2ab4d2e193e97e6d798610ee3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscreeze/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyscreeze/default.nix b/pkgs/development/python-modules/pyscreeze/default.nix
index 9d09cdacfb8d..729065a062c0 100644
--- a/pkgs/development/python-modules/pyscreeze/default.nix
+++ b/pkgs/development/python-modules/pyscreeze/default.nix
@@ -10,7 +10,7 @@
 }:
 buildPythonPackage {
   pname = "pyscreeze";
-  version = "0.1.26";
+  version = "0.1.28";
   format = "setuptools";
 
   src = fetchFromGitHub {
