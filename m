From: "Roman Timushev" <rtimush@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] cfn-lint: propagate setuptools
Date: Tue, 12 Nov 2019 14:00:45 +0000
Message-ID: <73287.patch.dfac4a0f4395@nixpkgs.nixlore.dev>
In-Reply-To: <73287@nixpkgs.nixlore.dev>
References: <73287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73287/commits/dfac4a0f439562b2d16e7732ba96358d39cc77e1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cfn-lint/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index 15133257738a..5dc84e07eb0c 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -8,6 +8,7 @@
 , jsonpatch
 , jsonschema
 , pathlib2
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -27,6 +28,7 @@ buildPythonPackage rec {
     jsonpatch
     jsonschema
     pathlib2
+    setuptools
   ];
 
   # No tests included in archive
