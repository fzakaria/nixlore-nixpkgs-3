From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncua: 2.2.0 -> 3.0.1
Date: Tue, 29 Dec 2026 14:26:02 +0000
Message-ID: <608947.patch.aa4b1703683d@nixpkgs.nixlore.dev>
In-Reply-To: <608947@nixpkgs.nixlore.dev>
References: <608947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608947/commits/aa4b1703683dc17f0df1d0cf98acba7ea78b2b2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncua/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncua/default.nix b/pkgs/development/python-modules/asyncua/default.nix
index c5f641dc6cb8..a6f3446d5916 100644
--- a/pkgs/development/python-modules/asyncua/default.nix
+++ b/pkgs/development/python-modules/asyncua/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asyncua";
-  version = "2.2.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "FreeOpcUa";
     repo = "opcua-asyncio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QEW/qiniI4anTBrDc9GT764+adfkvFsv18jfD4NU8iU=";
+    hash = "sha256-qWCc+E46+/S5S8HcM0XNmw1cSShmX6Y4xZAJcOGG/TI=";
     fetchSubmodules = true;
   };
 
