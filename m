From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsebcli: 3.27.7 -> 3.27.8
Date: Mon, 14 Dec 2026 10:14:40 +0000
Message-ID: <602266.patch.5bc7e485081a@nixpkgs.nixlore.dev>
In-Reply-To: <602266@nixpkgs.nixlore.dev>
References: <602266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602266/commits/5bc7e485081abbf516942d87136840913946d223
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awsebcli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index 4a15e16ae375..7557834b8fa7 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -27,7 +27,7 @@ in
 
 python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "awsebcli";
-  version = "3.27.7";
+  version = "3.27.8";
   pyproject = true;
   doInstallCheck = true;
 
@@ -35,7 +35,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     owner = "aws";
     repo = "aws-elastic-beanstalk-cli";
     tag = finalAttrs.version;
-    hash = "sha256-5K3Z5W1Y216JplpqTBiaULuJocI+eWGNd/6jmYidWTw=";
+    hash = "sha256-N3vR6UswoEKdYDq2CKarYk+rze3THR1QPPnykS0QztQ=";
   };
 
   pythonRelaxDeps = [
