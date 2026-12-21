From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.buildstream-plugins-community: 2.5.0 -> 2.6.0
Date: Mon, 21 Dec 2026 15:45:17 +0000
Message-ID: <605589.patch.aa72d6ad4db6@nixpkgs.nixlore.dev>
In-Reply-To: <605589@nixpkgs.nixlore.dev>
References: <605589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605589/commits/aa72d6ad4db6c16a51ebc3da9c4416c37e16a9ec
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a7b87dd72e247267161c17626a4c0042ca29fdb)
---
 .../python-modules/buildstream-plugins-community/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
index c215fe071a31..70a264d955ca 100644
--- a/pkgs/development/python-modules/buildstream-plugins-community/default.nix
+++ b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "buildstream-plugins-community";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "buildstream";
     repo = "buildstream-plugins-community";
     tag = finalAttrs.version;
-    hash = "sha256-Ti77M9S4QzOBrENl4jRufwiqWLLdbr/w4ZQaJc7JEDA=";
+    hash = "sha256-5B85yn4eti6sUtozfPaxK0y0tfF5KOvS2XvMPidrJT4=";
   };
 
   build-system = [
