From: "Jarl Gunnar T. Flaten" <jarl.flaten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/undervolt: correct description of numerical input
Date: Tue, 04 Jun 2019 12:57:04 +0000
Message-ID: <62659.patch.c84abf7cb43a@nixpkgs.nixlore.dev>
In-Reply-To: <62659@nixpkgs.nixlore.dev>
References: <62659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62659/commits/c84abf7cb43a030d12aa8a38cee3a20984669244
X-GitHub-Login: jarlg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/undervolt.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
index e5ef0601de3c..92195606ab99 100644
--- a/nixos/modules/services/hardware/undervolt.nix
+++ b/nixos/modules/services/hardware/undervolt.nix
@@ -35,7 +35,7 @@ in {
       type = types.nullOr types.str;
       default = null;
       description = ''
-        The amount of voltage to offset the CPU cores by. Accepts a floating point number.
+        The amount of voltage to offset the CPU cores by. Accepts a negative integer.
       '';
     };
 
@@ -43,7 +43,7 @@ in {
       type = types.nullOr types.str;
       default = null;
       description = ''
-        The amount of voltage to offset the GPU by. Accepts a floating point number.
+        The amount of voltage to offset the GPU by. Accepts a negative integer.
       '';
     };
 
@@ -51,7 +51,7 @@ in {
       type = types.nullOr types.str;
       default = null;
       description = ''
-        The amount of voltage to offset uncore by. Accepts a floating point number.
+        The amount of voltage to offset uncore by. Accepts a negative integer.
       '';
     };
 
@@ -59,7 +59,7 @@ in {
       type = types.nullOr types.str;
       default = null;
       description = ''
-        The amount of voltage to offset analogio by. Accepts a floating point number.
+        The amount of voltage to offset analogio by. Accepts a negative integer.
       '';
     };
 
@@ -67,7 +67,7 @@ in {
       type = types.nullOr types.str;
       default = null;
       description = ''
-        The temperature target. Accepts a floating point number.
+        The temperature target. Accepts a negative integer.
       '';
     };
 
@@ -75,7 +75,7 @@ in {
       type = types.nullOr types.str;
       default = null;
       description = ''
-        The temperature target on AC power. Accepts a floating point number.
+        The temperature target on AC power. Accepts a negative integer.
       '';
     };
 
@@ -83,7 +83,7 @@ in {
       type = types.nullOr types.str;
       default = null;
       description = ''
-        The temperature target on battery power. Accepts a floating point number.
+        The temperature target on battery power. Accepts a negative integer.
       '';
     };
   };
