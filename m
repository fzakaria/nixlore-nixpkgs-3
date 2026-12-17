From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioipp: 0.22.1 -> 0.22.2
Date: Thu, 17 Dec 2026 09:10:58 +0000
Message-ID: <603596.patch.5707f5a23f52@nixpkgs.nixlore.dev>
In-Reply-To: <603596@nixpkgs.nixlore.dev>
References: <603596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603596/commits/5707f5a23f52f75e6d93c5f93a8c9f09fcf6b4ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioipp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioipp/default.nix b/pkgs/development/python-modules/aioipp/default.nix
index f3830bc3283f..10ff6183430f 100644
--- a/pkgs/development/python-modules/aioipp/default.nix
+++ b/pkgs/development/python-modules/aioipp/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioipp";
-  version = "0.22.1";
+  version = "0.22.2";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "brianegge";
     repo = "aioipp";
     tag = finalAttrs.version;
-    hash = "sha256-Mq5tf2js67l2tQHvjieY9SIPJiDsL2cD9BDzGEohs9E=";
+    hash = "sha256-ciZICQFkqbJmCpYMelL1G9OxzOxXZ5oEuA25qILaEqA=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
