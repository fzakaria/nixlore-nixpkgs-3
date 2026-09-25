From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdown: 6.5.2 -> 7.0.1
Date: Fri, 25 Sep 2026 09:57:03 +0000
Message-ID: <566793.patch.09ff97af669f@nixpkgs.nixlore.dev>
In-Reply-To: <566793@nixpkgs.nixlore.dev>
References: <566793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566793/commits/09ff97af669ffe97f0b21c9f9337c922d5746f2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
index 55cfc8749159..324407d7fef2 100644
--- a/pkgs/development/python-modules/gdown/default.nix
+++ b/pkgs/development/python-modules/gdown/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gdown";
-  version = "6.5.2";
+  version = "7.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-03Lufhn7Uh7M3D+px3s4zgWR2GuD7bexUYNUF6/rFi8=";
+    hash = "sha256-xH43y32+7E+YrxdZHt7ZUms7cllB9ya/kN9p1IHhUSU=";
   };
 
   build-system = [
