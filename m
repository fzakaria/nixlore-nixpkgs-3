From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bluetti-modbus: 0.79.0 -> 0.81.0
Date: Wed, 23 Dec 2026 17:29:01 +0000
Message-ID: <606551.patch.4ef9b84c6ab2@nixpkgs.nixlore.dev>
In-Reply-To: <606551@nixpkgs.nixlore.dev>
References: <606551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606551/commits/4ef9b84c6ab21537ec2d1c2edcbbd3cbf366f0e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bluetti-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bluetti-modbus/default.nix b/pkgs/development/python-modules/bluetti-modbus/default.nix
index 8251add97c8f..99ed4fe17d2f 100644
--- a/pkgs/development/python-modules/bluetti-modbus/default.nix
+++ b/pkgs/development/python-modules/bluetti-modbus/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bluetti-modbus";
-  version = "0.79.0";
+  version = "0.81.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bluetti-community";
     repo = "bluetti-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-rvIpSsGhYUBcAFgGfJvuscLzI5w/dERTcDecDGVgEMY=";
+    hash = "sha256-OpD/oJkWA8z2Khfxx33hMLI/siBwN8hA050Mq6ni3G0=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
