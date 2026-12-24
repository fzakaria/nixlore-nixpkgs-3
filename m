From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiolibdatachannel: 2026.12.20 -> 2026.12.24
Date: Thu, 24 Dec 2026 12:54:43 +0000
Message-ID: <606901.patch.78feed537744@nixpkgs.nixlore.dev>
In-Reply-To: <606901@nixpkgs.nixlore.dev>
References: <606901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606901/commits/78feed53774460c7cd9bc64ac65cc547c40c6939
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiolibdatachannel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiolibdatachannel/default.nix b/pkgs/development/python-modules/aiolibdatachannel/default.nix
index 0c14d25fce29..ee167a7db476 100644
--- a/pkgs/development/python-modules/aiolibdatachannel/default.nix
+++ b/pkgs/development/python-modules/aiolibdatachannel/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiolibdatachannel";
-  version = "2026.12.20";
+  version = "2026.12.24";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     repo = "aiolibdatachannel";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-/UL5QYToZDkCnIndIo4WPVSWekSMpbOFhe1iSFsvPdA=";
+    hash = "sha256-2FeZHbY6J4krIXGyqgkhEXTw1jQZr1yUMQe9AUCqmSc=";
   };
 
   postPatch = ''
