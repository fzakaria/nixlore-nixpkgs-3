From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyscreeze: fix version mismatch
Date: Sun, 27 Dec 2026 10:43:48 +0000
Message-ID: <607992.patch.48889a166acb@nixpkgs.nixlore.dev>
In-Reply-To: <607992@nixpkgs.nixlore.dev>
References: <607992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607992/commits/48889a166acbacc2ab4d2e193e97e6d798610ee3
X-GitHub-Login: louis-thevenet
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
