From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypalazzetti: 0.2.1 -> 0.3.1
Date: Thu, 31 Dec 2026 16:35:34 +0000
Message-ID: <609894.patch.42f5450704fa@nixpkgs.nixlore.dev>
In-Reply-To: <609894@nixpkgs.nixlore.dev>
References: <609894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609894/commits/42f5450704fa658507e3d40732b06d147e7e970a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypalazzetti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypalazzetti/default.nix b/pkgs/development/python-modules/pypalazzetti/default.nix
index 4bc74835ebea..50a54a078465 100644
--- a/pkgs/development/python-modules/pypalazzetti/default.nix
+++ b/pkgs/development/python-modules/pypalazzetti/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pypalazzetti";
-  version = "0.2.1";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dotvav";
     repo = "py-palazzetti-api";
     tag = "v${version}";
-    hash = "sha256-t4mTCJZny6FkG1Mz6lKJqJf95yhNq9u6BGSZX/679ls=";
+    hash = "sha256-57VN51rIourNcTcTeE5yTL4i83WbcZxAPKV9qmjFgUU=";
   };
 
   build-system = [ setuptools ];
