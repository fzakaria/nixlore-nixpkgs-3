From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-testmon: 2.4.1 -> 2.4.3b4
Date: Tue, 15 Dec 2026 05:07:58 +0000
Message-ID: <602635.patch.f629a760e5e9@nixpkgs.nixlore.dev>
In-Reply-To: <602635@nixpkgs.nixlore.dev>
References: <602635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602635/commits/f629a760e5e9c60a929817246cd5701a0bdd70d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-testmon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index d9394cbb18ad..848ea8f86cf2 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-testmon";
-  version = "2.4.1";
+  version = "2.4.3b4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tarpas";
     repo = "pytest-testmon";
     tag = "v${version}";
-    hash = "sha256-uRNlW2qrB5uVUKq8Njn4ICfRmGMNTujKCmNmS9pOzTM=";
+    hash = "sha256-yIp6kk61n/L6FLOoi8jKWkIPQYII3L8RoQ/g1+Uw8GY=";
   };
 
   build-system = [ setuptools ];
