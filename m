From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.opentelemetry-api: 1.43.0 -> 1.45.2
Date: Sun, 08 Nov 2026 22:59:53 +0000
Message-ID: <585167.patch.3f10478bd54a@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/3f10478bd54a72b5fbf80c26e43c7bf00779b499
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108225953.dNnlqYeKdY49jC-U9vXj1zLopsAAhb-jpGrD4fTJ4OY@z>

Diff: https://github.com/open-telemetry/opentelemetry-python/compare/v1.43.0...v1.45.2

Changelog: https://github.com/open-telemetry/opentelemetry-python/releases/tag/v1.45.2
---
 pkgs/development/python-modules/opentelemetry-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
index c3af4ad016e0..e8a9fc6364c6 100644
--- a/pkgs/development/python-modules/opentelemetry-api/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -14,7 +14,7 @@
 let
   self = buildPythonPackage rec {
     pname = "opentelemetry-api";
-    version = "1.43.0";
+    version = "1.45.2";
     pyproject = true;
 
     # to avoid breakage, every package in opentelemetry-python must inherit this version, src, and meta
@@ -22,7 +22,7 @@ let
       owner = "open-telemetry";
       repo = "opentelemetry-python";
       tag = "v${version}";
-      hash = "sha256-NnRx0sMVlht2CVXeKjP7mZlzhyOqU/YyveDMWRbmAD8=";
+      hash = "sha256-Ikcm5BvmMwL8GvaNwZlen55oTesFx9qOyJvEAnT2/r0=";
     };
 
     sourceRoot = "${src.name}/opentelemetry-api";
