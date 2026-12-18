From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.led-ble: 1.1.12 -> 1.1.13
Date: Fri, 18 Dec 2026 17:54:46 +0000
Message-ID: <604327.patch.48d1d1e15701@nixpkgs.nixlore.dev>
In-Reply-To: <604327@nixpkgs.nixlore.dev>
References: <604327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604327/commits/48d1d1e15701644207cff13b4e90681a2e7862b3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/led-ble/compare/v1.1.12...v1.1.13

Changelog: https://github.com/Bluetooth-Devices/led-ble/blob/v1.1.13/CHANGELOG.md
---
 pkgs/development/python-modules/led-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/led-ble/default.nix b/pkgs/development/python-modules/led-ble/default.nix
index 23df3d52cbac..30dc6af74a18 100644
--- a/pkgs/development/python-modules/led-ble/default.nix
+++ b/pkgs/development/python-modules/led-ble/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "led-ble";
-  version = "1.1.12";
+  version = "1.1.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "led-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NPxDcdrcscvqfsJAqq4ZJEWedsWsPKBYEsiUambU7rA=";
+    hash = "sha256-K42ApEssxCTO5vSzw5iiykwLEUNfNNAc1VEGVYwOwFY=";
   };
 
   build-system = [ poetry-core ];
