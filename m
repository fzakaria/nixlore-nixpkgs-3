From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 5.7.5 -> 5.7.6
Date: Wed, 16 Dec 2026 01:21:54 +0000
Message-ID: <603020.patch.dd9a9bf8c041@nixpkgs.nixlore.dev>
In-Reply-To: <603020@nixpkgs.nixlore.dev>
References: <603020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603020/commits/dd9a9bf8c0418b5c0a613a41d37e2e0a33ea9921
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 1966c81cc0f1..9436490f39eb 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "5.7.5";
+  version = "5.7.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u9cDvD5/soRwyNpgnfWhw8qTk1W0keTTGm+fe+Le2Uc=";
+    hash = "sha256-JwBkHHge1c5HoftV1q/fKsyvvFWCCisnB2ZFufUHTtI=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
