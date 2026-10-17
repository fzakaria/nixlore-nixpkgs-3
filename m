From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gdown: 6.5.2 -> 7.0.0
Date: Sat, 17 Oct 2026 08:31:52 +0000
Message-ID: <575181.patch.66809cec2140@nixpkgs.nixlore.dev>
In-Reply-To: <575181@nixpkgs.nixlore.dev>
References: <575181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575181/commits/66809cec2140d538ed88fb398dd4300b07dfb67a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
index 55cfc8749159..69bacfbf2949 100644
--- a/pkgs/development/python-modules/gdown/default.nix
+++ b/pkgs/development/python-modules/gdown/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gdown";
-  version = "6.5.2";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-03Lufhn7Uh7M3D+px3s4zgWR2GuD7bexUYNUF6/rFi8=";
+    hash = "sha256-bm1FrgJYBJc1o9GMJcsd5K3Zv2cuDEuxHFPNDMmicMQ=";
   };
 
   build-system = [
