From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lifx-emulator-core: 3.15.2 -> 3.15.3
Date: Tue, 15 Dec 2026 09:56:58 +0000
Message-ID: <602709.patch.9678652e830a@nixpkgs.nixlore.dev>
In-Reply-To: <602709@nixpkgs.nixlore.dev>
References: <602709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602709/commits/9678652e830ac250db657fc5bb6c70b7479ecda0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/lifx-emulator-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-emulator-core/default.nix b/pkgs/development/python-modules/lifx-emulator-core/default.nix
index d576ec56e263..4c0f3f0e5356 100644
--- a/pkgs/development/python-modules/lifx-emulator-core/default.nix
+++ b/pkgs/development/python-modules/lifx-emulator-core/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-emulator-core";
-  version = "3.15.2";
+  version = "3.15.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-emulator";
     tag = "core-v${finalAttrs.version}";
-    hash = "sha256-tmBFtsfK0nwFkogvylyHSAyROp88E3MokMdUwWhBhZ4=";
+    hash = "sha256-29vuoc1fh+NAdeBdpi9JDYASsKJQzZtcCan48O0WQtk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/lifx-emulator-core";
