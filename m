From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 5.7.6 -> 5.10.0
Date: Sun, 27 Dec 2026 23:22:21 +0000
Message-ID: <608267.patch.b0ff7be4007c@nixpkgs.nixlore.dev>
In-Reply-To: <608267@nixpkgs.nixlore.dev>
References: <608267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608267/commits/b0ff7be4007cc1502f49d5458dcb144710395a02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 9436490f39eb..75ecadcf01ab 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "5.7.6";
+  version = "5.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JwBkHHge1c5HoftV1q/fKsyvvFWCCisnB2ZFufUHTtI=";
+    hash = "sha256-osYjB2PMBcdep3tziV2uJL2k15XkXVhZveIJMNaudWE=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
