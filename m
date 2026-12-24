From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python3Packages.sentry-sdk: 2.74.0 -> 3.1.0
Date: Thu, 24 Dec 2026 07:07:28 +0000
Message-ID: <606803.patch.4c3e2b0d4c0d@nixpkgs.nixlore.dev>
In-Reply-To: <606803@nixpkgs.nixlore.dev>
References: <606803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606803/commits/4c3e2b0d4c0da6241d06104a0e14351545bb2554
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224070728.GcbX8ayzKkTdYs-90pVkBqE3IiFA16RNdPejBbM9NbA@z>

---
 pkgs/development/python-modules/sentry-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 2e484080a777..a2bea2dd3be5 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -71,14 +71,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sentry-sdk";
-  version = "2.74.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "sentry-python";
     tag = finalAttrs.version;
-    hash = "sha256-LB8u5yuI47if9rsW9w0d/UsPtj2/6b9yvziaqqxp68E=";
+    hash = "sha256-o55OPmUSFR+B0QeoolpxJ00ELB363nwr76QL/2EGROU=";
   };
 
   postPatch = ''
