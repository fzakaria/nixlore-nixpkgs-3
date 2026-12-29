From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosendspin-mpris: 3.1.0 -> 3.1.1
Date: Tue, 29 Dec 2026 22:01:30 +0000
Message-ID: <609155.patch.3c3ee4c36c33@nixpkgs.nixlore.dev>
In-Reply-To: <609155@nixpkgs.nixlore.dev>
References: <609155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609155/commits/3c3ee4c36c33fc41c44510c53a3aa963ab74e017
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosendspin-mpris/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin-mpris/default.nix b/pkgs/development/python-modules/aiosendspin-mpris/default.nix
index e16e8dc942ab..8860890cab97 100644
--- a/pkgs/development/python-modules/aiosendspin-mpris/default.nix
+++ b/pkgs/development/python-modules/aiosendspin-mpris/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosendspin-mpris";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abmantis";
     repo = "aiosendspin-mpris";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fWhpTClyvbfRBijp2U7w/iKg2jU9hnSJWiLzUrQFs+0=";
+    hash = "sha256-bR7vlBYUZ7jrzlrEXaoV0h6T6Q4CmySuGSlCySvU9hA=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
