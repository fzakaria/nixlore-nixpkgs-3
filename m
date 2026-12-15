From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ripser: 0.6.15 -> 0.7.1
Date: Tue, 15 Dec 2026 03:06:49 +0000
Message-ID: <602617.patch.359e0a15a1ee@nixpkgs.nixlore.dev>
In-Reply-To: <602617@nixpkgs.nixlore.dev>
References: <602617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602617/commits/359e0a15a1ee408f3cd2afb954814e97b2b0d71c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ripser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ripser/default.nix b/pkgs/development/python-modules/ripser/default.nix
index 793738395432..8badbb6e8153 100644
--- a/pkgs/development/python-modules/ripser/default.nix
+++ b/pkgs/development/python-modules/ripser/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "ripser";
-  version = "0.6.15";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-tda";
     repo = "ripser.py";
     tag = "v${version}";
-    hash = "sha256-zzqyTVhoL8l/fN0nnkzmyxNG4t1s9z0ZueKkc/NO5FA=";
+    hash = "sha256-HraDNxUJbPE6bRObKZFDgfKol0fcG4hNDv0nh5j3LqY=";
   };
 
   build-system = [
