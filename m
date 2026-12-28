From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dwdwfsapi: 1.2.1 -> 1.3.0
Date: Mon, 28 Dec 2026 22:02:58 +0000
Message-ID: <608685.patch.26ba0efe94e6@nixpkgs.nixlore.dev>
In-Reply-To: <608685@nixpkgs.nixlore.dev>
References: <608685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608685/commits/26ba0efe94e6985bb94e5528ff61a898d73302e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dwdwfsapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dwdwfsapi/default.nix b/pkgs/development/python-modules/dwdwfsapi/default.nix
index eeb97c9f08ca..e431057182fe 100644
--- a/pkgs/development/python-modules/dwdwfsapi/default.nix
+++ b/pkgs/development/python-modules/dwdwfsapi/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dwdwfsapi";
-  version = "1.2.1";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-NuXpSZS8a9kte5b32Nf1hkr2Q4pRputVOdlXICQ7r+I=";
+    hash = "sha256-f9msq50oVjnH7nmYFlWsWrTACj/EdZsN0uKYBpArzNA=";
   };
 
   build-system = [ hatchling ];
