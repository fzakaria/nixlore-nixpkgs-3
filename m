From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.countryguess: 0.4.9 -> 0.4.10
Date: Thu, 17 Dec 2026 21:41:25 +0000
Message-ID: <603949.patch.b80b7cf11d53@nixpkgs.nixlore.dev>
In-Reply-To: <603949@nixpkgs.nixlore.dev>
References: <603949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603949/commits/b80b7cf11d533aa34e0e02ef2c8323be6655a16e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/countryguess/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/countryguess/default.nix b/pkgs/development/python-modules/countryguess/default.nix
index 2f6d64371d7d..d4dad13674cf 100644
--- a/pkgs/development/python-modules/countryguess/default.nix
+++ b/pkgs/development/python-modules/countryguess/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "countryguess";
-  version = "0.4.9";
+  version = "0.4.10";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "plotski";
     repo = "countryguess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RlOOao6aU3MylghDyOeg3poYQw+0UhljN79/ZBLjq24=";
+    hash = "sha256-GuGhSwdUhHsrhZFxqAHTq88TQU0IiO3lDXjMToMGnXw=";
   };
 
   build-system = [
