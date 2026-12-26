From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qingping-ble: 1.3.0 -> 1.3.1
Date: Sat, 26 Dec 2026 13:44:02 +0000
Message-ID: <607642.patch.f450e89698d0@nixpkgs.nixlore.dev>
In-Reply-To: <607642@nixpkgs.nixlore.dev>
References: <607642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607642/commits/f450e89698d049b2d102abb020be103f3e2746a3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bluetooth-devices/qingping-ble/compare/v1.3.0...v1.3.1

Changelog: https://github.com/Bluetooth-Devices/qingping-ble/blob/v1.3.1/CHANGELOG.md
---
 pkgs/development/python-modules/qingping-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qingping-ble/default.nix b/pkgs/development/python-modules/qingping-ble/default.nix
index 3c8a24e784aa..5c7980d73dd1 100644
--- a/pkgs/development/python-modules/qingping-ble/default.nix
+++ b/pkgs/development/python-modules/qingping-ble/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "qingping-ble";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bluetooth-devices";
     repo = "qingping-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MxZ1iN0WX9x5NngLgl7FRoC+ZGKIGGviJTruCBUPzFY=";
+    hash = "sha256-RKsQPyUj5la0hhhyRcRfMvDvAMYvsfMw2vwwT1iVgYs=";
   };
 
   build-system = [ poetry-core ];
