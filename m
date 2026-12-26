From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: 37.0 -> 37.1
Date: Sat, 26 Dec 2026 13:15:07 +0000
Message-ID: <607633.patch.4140767e6be6@nixpkgs.nixlore.dev>
In-Reply-To: <607633@nixpkgs.nixlore.dev>
References: <607633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607633/commits/4140767e6be6b1b8fd929114ca43dedf8aa05496
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v37.0...v37.1

Changelog: https://github.com/protocolbuffers/protobuf/releases/tag/v37.1
---
 pkgs/development/libraries/protobuf/37.nix     | 4 ++--
 pkgs/development/python-modules/protobuf/7.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/37.nix b/pkgs/development/libraries/protobuf/37.nix
index 50ccb5cf2cbf..24cad7cbb165 100644
--- a/pkgs/development/libraries/protobuf/37.nix
+++ b/pkgs/development/libraries/protobuf/37.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "37.0";
-    hash = "sha256-2n1Iz7TkbwMCZZBRxKCIfv5HPEaZffS4KV25E9oS4R8=";
+    version = "37.1";
+    hash = "sha256-pC8ypr1RyfRjRoFs5zf/uTl+Y8iJLoHlv3niYAnkCQw=";
   }
   // args
 )
diff --git a/pkgs/development/python-modules/protobuf/7.nix b/pkgs/development/python-modules/protobuf/7.nix
index 19cefbca9685..5bd9d9fe85ff 100644
--- a/pkgs/development/python-modules/protobuf/7.nix
+++ b/pkgs/development/python-modules/protobuf/7.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "protobuf";
-  version = "7.37.0";
+  version = "7.37.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-DYBZDMTZp7DvllN/6eTctavJIZ7qEcjx21kVaUCo6mg=";
+    hash = "sha256-MYUNxP2Rab5la8+PAoIc9Y+VLlBHDl1ShJDgfQzfYBk=";
   };
 
   build-system = [ setuptools ];
