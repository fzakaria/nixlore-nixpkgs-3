From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioengiebelgium: 0.14.0 -> 0.19.1
Date: Mon, 07 Dec 2026 15:17:32 +0000
Message-ID: <598799.patch.841d52389f24@nixpkgs.nixlore.dev>
In-Reply-To: <598799@nixpkgs.nixlore.dev>
References: <598799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598799/commits/841d52389f246d7dc0436c7c45502a9c7b19d3e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioengiebelgium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioengiebelgium/default.nix b/pkgs/development/python-modules/aioengiebelgium/default.nix
index fbb41b1bfa14..910f1f62fbbe 100644
--- a/pkgs/development/python-modules/aioengiebelgium/default.nix
+++ b/pkgs/development/python-modules/aioengiebelgium/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioengiebelgium";
-  version = "0.14.0";
+  version = "0.19.1";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "DaanVervacke";
     repo = "aioengiebelgium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wcDkloLyVL9glIWuGib554PYNCD5A4+1en2hx2lxDHI=";
+    hash = "sha256-5DQoG+ZjeLE9WwDGYPhZPj7ko1Tpx14Zisu5IxuIuk0=";
   };
 
   build-system = [ uv-build ];
