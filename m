From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.safety-schemas: 0.0.21 -> 0.0.22
Date: Thu, 26 Nov 2026 14:41:14 +0000
Message-ID: <593662.patch.dc57eeb8af5b@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/dc57eeb8af5bc874e10f9ac1f822a4a79547ae54
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144114.T_jzdbBqBOBL0uxB_QnhVqP9P5FeV83h9jVrJrnqhw0@z>

---
 pkgs/development/python-modules/safety-schemas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/safety-schemas/default.nix b/pkgs/development/python-modules/safety-schemas/default.nix
index 2643574b565a..2583a4c02b8e 100644
--- a/pkgs/development/python-modules/safety-schemas/default.nix
+++ b/pkgs/development/python-modules/safety-schemas/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "safety-schemas";
-  version = "0.0.21";
+  version = "0.0.22";
   pyproject = true;
 
   src = fetchPypi {
     pname = "safety_schemas";
     inherit (finalAttrs) version;
-    hash = "sha256-BrbSiUZK0VHDrbnoMe6jH5oigNC5vNN1A9uw0D00JfI=";
+    hash = "sha256-TdTAFrwOTG6z6R4LuHkEy6wC+KVKgqG+OPzOIU3S31M=";
   };
 
   postPatch = ''
