From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cantools: 45.1.2 -> 46.0.0
Date: Sat, 28 Nov 2026 19:11:18 +0000
Message-ID: <594676.patch.25649eee1a3a@nixpkgs.nixlore.dev>
In-Reply-To: <594676@nixpkgs.nixlore.dev>
References: <594676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594676/commits/25649eee1a3a1ffaa286c7a705c5bf3315cd91d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cantools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cantools/default.nix b/pkgs/development/python-modules/cantools/default.nix
index 733f8936927e..3ca2b4cc1000 100644
--- a/pkgs/development/python-modules/cantools/default.nix
+++ b/pkgs/development/python-modules/cantools/default.nix
@@ -18,12 +18,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cantools";
-  version = "45.1.2";
+  version = "46.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-yfkFmukCiQIGXV/ER4codJ4ngV9VSOaySfljNQ2BLo4=";
+    hash = "sha256-0ptp9dkekV0eKACUgG8tbpCIF8ctdjxMlneeOBWYvqE=";
   };
 
   build-system = [
