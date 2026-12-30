From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.renderers: 0.3.0 -> 0.4.1
Date: Wed, 30 Dec 2026 23:31:31 +0000
Message-ID: <609614.patch.d3bea2871562@nixpkgs.nixlore.dev>
In-Reply-To: <609614@nixpkgs.nixlore.dev>
References: <609614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609614/commits/d3bea2871562f062a82b14e0df6db2d15f1fd4c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/renderers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/renderers/default.nix b/pkgs/development/python-modules/renderers/default.nix
index 3cdf3823e05d..b5aa7b73616f 100644
--- a/pkgs/development/python-modules/renderers/default.nix
+++ b/pkgs/development/python-modules/renderers/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "renderers";
-  version = "0.3.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PrimeIntellect-ai";
     repo = "renderers";
     tag = "renderers-v${finalAttrs.version}";
-    hash = "sha256-3SfxCx/v/ARwOdv2iXdf4RAND7UXPZ0xop9o8RGitmw=";
+    hash = "sha256-LuLQeuddA88AL06jM3oGJ96noaFAdFnXn4FMoYHrNBA=";
   };
 
   env = {
