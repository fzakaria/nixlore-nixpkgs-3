From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcstatus: 15.0.1 -> 15.0.2
Date: Wed, 30 Dec 2026 00:47:28 +0000
Message-ID: <609223.patch.9cdae16df720@nixpkgs.nixlore.dev>
In-Reply-To: <609223@nixpkgs.nixlore.dev>
References: <609223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609223/commits/9cdae16df720a5ab564d5da77f2118de3f2394a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcstatus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcstatus/default.nix b/pkgs/development/python-modules/mcstatus/default.nix
index 453663267793..f8e537c3a7c2 100644
--- a/pkgs/development/python-modules/mcstatus/default.nix
+++ b/pkgs/development/python-modules/mcstatus/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mcstatus";
-  version = "15.0.1";
+  version = "15.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "py-mine";
     repo = "mcstatus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sqWWj47zBhu16W+iFLiLjW0CyzHeelS3le4iqZ3rrc4=";
+    hash = "sha256-8wHmXcpJFI2tdYgvHnW1CJBU3FV62M3rL5Uf/9cEtsA=";
   };
 
   build-system = [
