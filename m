From: =?utf-8?q?B=C5=82a=C5=BCej_Sowa?= <bsowa123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydsdl: 1.22.2 -> 1.25.0
Date: Mon, 21 Dec 2026 12:03:03 +0000
Message-ID: <605477.patch.baa69efbd5ff@nixpkgs.nixlore.dev>
In-Reply-To: <605477@nixpkgs.nixlore.dev>
References: <605477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605477/commits/baa69efbd5ffe4c48a7b6b6d98d81da5ef5ff809
X-GitHub-Login: bjsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydsdl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydsdl/default.nix b/pkgs/development/python-modules/pydsdl/default.nix
index 097f1bd10f9a..a099877074aa 100644
--- a/pkgs/development/python-modules/pydsdl/default.nix
+++ b/pkgs/development/python-modules/pydsdl/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pydsdl";
-  version = "1.22.2";
+  version = "1.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenCyphal";
     repo = "pydsdl";
     tag = version;
-    hash = "sha256-JQE7e735arclu7avLu0Nf/ecULd0wuPmxyO3DtDsxLs=";
+    hash = "sha256-GD842PaOvy6UIgDBujsUmybmBczW2VwUeWOaN7LmFUE=";
   };
 
   build-system = [ setuptools ];
