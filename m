From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastjet: 3.5.2.0 -> 3.5.3.0
Date: Sun, 27 Dec 2026 18:40:16 +0000
Message-ID: <608163.patch.9e95573f1e0d@nixpkgs.nixlore.dev>
In-Reply-To: <608163@nixpkgs.nixlore.dev>
References: <608163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608163/commits/9e95573f1e0dea4fe8658b85eab6d734a5f8acb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastjet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastjet/default.nix b/pkgs/development/python-modules/fastjet/default.nix
index 26b6adb2d1fd..68ff7b5564b3 100644
--- a/pkgs/development/python-modules/fastjet/default.nix
+++ b/pkgs/development/python-modules/fastjet/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastjet";
-  version = "3.5.2.0";
+  version = "3.5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     repo = "fastjet";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-uR7HK00s3uuojJ2x5LmNhvJHJ+umCOua4SUXafH0NEk=";
+    hash = "sha256-JgAQmPZP8JSOS31L7HxmSwhyq0zuP7HEFy64VAP6yzk=";
   };
 
   build-system = [
