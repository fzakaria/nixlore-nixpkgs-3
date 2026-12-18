From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.intesis-gw-modbus: 0.3.2 -> 0.4.0
Date: Fri, 18 Dec 2026 19:11:20 +0000
Message-ID: <604358.patch.959586820443@nixpkgs.nixlore.dev>
In-Reply-To: <604358@nixpkgs.nixlore.dev>
References: <604358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604358/commits/959586820443c3aa3ad5931f24249673a8c1bc8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/intesis-gw-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/intesis-gw-modbus/default.nix b/pkgs/development/python-modules/intesis-gw-modbus/default.nix
index 7e4aef964b13..d6e17c350a54 100644
--- a/pkgs/development/python-modules/intesis-gw-modbus/default.nix
+++ b/pkgs/development/python-modules/intesis-gw-modbus/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "intesis-gw-modbus";
-  version = "0.3.2";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TimoPtr";
     repo = "intesis-gw-modbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HaNop9NDsEn0FjpT+Skff7KzOaw3ZtSyJBN8pCURMY0=";
+    hash = "sha256-gHJTsgEOT/9NUyG/vY5XCHr3I+2Kp3Q5GXVLrUftwzE=";
   };
 
   postPatch = ''
