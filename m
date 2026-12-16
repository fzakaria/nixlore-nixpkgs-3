From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.redisvl: 0.34.0 -> 0.35.0
Date: Wed, 16 Dec 2026 17:29:57 +0000
Message-ID: <603290.patch.85ec265337b7@nixpkgs.nixlore.dev>
In-Reply-To: <603290@nixpkgs.nixlore.dev>
References: <603290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603290/commits/85ec265337b7f3b5547d4b622f6558e226b2ba52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/redisvl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redisvl/default.nix b/pkgs/development/python-modules/redisvl/default.nix
index e6b30e2fa41d..c414c4cb0179 100644
--- a/pkgs/development/python-modules/redisvl/default.nix
+++ b/pkgs/development/python-modules/redisvl/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "redisvl";
-  version = "0.34.0";
+  version = "0.35.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-vl-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EATsXncU9vT4n6Zj0zhg2fLuyz5GXKyCcd36cnt9mS0=";
+    hash = "sha256-hVRNqZ19RxYPhECTykN3Jsux+xtcEuhDKDI0yKlZVl4=";
   };
 
   build-system = [ hatchling ];
