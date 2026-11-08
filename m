From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.opentelemetry-instrumentation: 0.64b0 -> 0.66b2
Date: Sun, 08 Nov 2026 22:59:54 +0000
Message-ID: <585167.patch.fa1c719e4489@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/fa1c719e44899dbabb00389bb96c75749156cf58
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108225954.RP6BbRSS1CUfjp7-w5Cki_qvXjTGfHkZF10QEiK6QLk@z>

Diff: https://github.com/open-telemetry/opentelemetry-python-contrib/compare/v0.64b0...v0.66b2

Changelog: https://github.com/open-telemetry/opentelemetry-python-contrib/releases/tag/vv0.66b2
---
 .../python-modules/opentelemetry-instrumentation/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
index 83fd84b4be6f..5f7bff7c4a63 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opentelemetry-instrumentation";
-  version = "0.64b0";
+  version = "0.66b2";
   pyproject = true;
 
   # To avoid breakage, every package in opentelemetry-python-contrib must inherit this version, src, and meta
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "open-telemetry";
     repo = "opentelemetry-python-contrib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dOcDzJD1xxCN7+Zrn+2mF/gbZjy/XC6uAKDhpfYLf98=";
+    hash = "sha256-HGFhu+OcdFIYtrsv7ChGovLimaG+a1WM6rUtB+kxOUo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/opentelemetry-instrumentation";
