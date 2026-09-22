From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysigma: 2.4.0 -> 2.5.0
Date: Tue, 22 Sep 2026 20:48:49 +0000
Message-ID: <566001.patch.53b5537541b6@nixpkgs.nixlore.dev>
In-Reply-To: <566001@nixpkgs.nixlore.dev>
References: <566001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566001/commits/53b5537541b672a1240b924326c0c60a1689e518
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysigma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma/default.nix b/pkgs/development/python-modules/pysigma/default.nix
index dfb573593e0e..d3244eafc6e5 100644
--- a/pkgs/development/python-modules/pysigma/default.nix
+++ b/pkgs/development/python-modules/pysigma/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S1ndFHhn3LLr8ugodS5C9afpQU37zX22SOdGaiKrou4=";
+    hash = "sha256-Zw82f9+/q9rjjt0NDjy4TLr1wIITYM3OVVzxgi3nkJY=";
   };
 
   pythonRelaxDeps = [
