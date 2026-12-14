From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.5.40 -> 2.5.41
Date: Mon, 14 Dec 2026 23:23:44 +0000
Message-ID: <602556.patch.c074375dad39@nixpkgs.nixlore.dev>
In-Reply-To: <602556@nixpkgs.nixlore.dev>
References: <602556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602556/commits/c074375dad39a3efa05ac99b059e6bdb03482787
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 164b3c32b488..3276d8b6095b 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.40";
+  version = "2.5.41";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-MjaYIdWleu6YXf23FTPk5WHzZ0E6DxvyHck7GQ0bC1s=";
+    hash = "sha256-T1M5VGEe2+AwZ6be4FCTs7WdUp0SSDvO8XETSj2a/NU=";
   };
 
   build-system = [
