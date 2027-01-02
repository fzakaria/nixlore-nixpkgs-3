From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eigenpy: 3.14.0 -> 4.0.0
Date: Sat, 02 Jan 2027 17:12:29 +0000
Message-ID: <610681.patch.b12c6ae40f2b@nixpkgs.nixlore.dev>
In-Reply-To: <610681@nixpkgs.nixlore.dev>
References: <610681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610681/commits/b12c6ae40f2b05a57466c3a9be8aa5a272efae1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eigenpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
index 9575ac8a55a1..725c860d458d 100644
--- a/pkgs/development/python-modules/eigenpy/default.nix
+++ b/pkgs/development/python-modules/eigenpy/default.nix
@@ -25,14 +25,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "eigenpy";
-  version = "3.14.0";
+  version = "4.0.0";
   pyproject = false; # Built with cmake
 
   src = fetchFromGitHub {
     owner = "stack-of-tasks";
     repo = "eigenpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fYQVXCn2hElsZFQXEm313IdK/CZ+ZCmuK+Gj5uHb1c8=";
+    hash = "sha256-sD2j+u1nmDAoOT7b1QDaCabmmpIApuj9aIhfjqKc2Kg=";
   };
 
   outputs = [
