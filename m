From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jwcrypto: 1.6.1 -> 1.6.4
Date: Wed, 30 Dec 2026 06:22:19 +0000
Message-ID: <609306.patch.0be8c17e93a1@nixpkgs.nixlore.dev>
In-Reply-To: <609306@nixpkgs.nixlore.dev>
References: <609306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609306/commits/0be8c17e93a1b1eed72afc641d956f5e140091d0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2aa97e28ce05cdfcc50bb0c1e435b51ac4fad054)
---
 pkgs/development/python-modules/jwcrypto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jwcrypto/default.nix b/pkgs/development/python-modules/jwcrypto/default.nix
index 9a7ed0821f6b..e4e0d8b43445 100644
--- a/pkgs/development/python-modules/jwcrypto/default.nix
+++ b/pkgs/development/python-modules/jwcrypto/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jwcrypto";
-  version = "1.6.1";
+  version = "1.6.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-oeFXDaXC412803XsHSiRok3o6zXuLB/o6Rl477cs/pA=";
+    hash = "sha256-36jx26IkVWA7nt2h7zwH4KKsfiBZtLjKBbGDCim3654=";
   };
 
   build-system = [ hatchling ];
