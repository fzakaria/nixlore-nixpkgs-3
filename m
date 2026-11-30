From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.huawei-lte-api: 2.0.1 -> 3.2.2
Date: Mon, 30 Nov 2026 11:01:22 +0000
Message-ID: <595511.patch.807c869ba675@nixpkgs.nixlore.dev>
In-Reply-To: <595511@nixpkgs.nixlore.dev>
References: <595511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595511/commits/807c869ba675417c12ee3751955d3426bb515ac3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huawei-lte-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huawei-lte-api/default.nix b/pkgs/development/python-modules/huawei-lte-api/default.nix
index 6ce6b7066efc..c0c754f3bea1 100644
--- a/pkgs/development/python-modules/huawei-lte-api/default.nix
+++ b/pkgs/development/python-modules/huawei-lte-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "huawei-lte-api";
-  version = "2.0.1";
+  version = "3.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Salamek";
     repo = "huawei-lte-api";
     tag = version;
-    hash = "sha256-5BXVzTt6M8sEJtsoz/CYezJWNQTcLEw8rLJd4mAPQks=";
+    hash = "sha256-yKa/eKfWv86D9PMqMqN4fw1Ulj2PyS1LB2+ZqTT6Tew=";
   };
 
   build-system = [ setuptools ];
