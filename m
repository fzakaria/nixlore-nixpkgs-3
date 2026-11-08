From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.opentelemetry-api: 1.45.2 -> 1.46.2
Date: Sun, 08 Nov 2026 23:00:00 +0000
Message-ID: <585167.patch.c024ca0b6213@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/c024ca0b6213172b5727b4eab919ca86ba186fda
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-telemetry/opentelemetry-python/compare/v1.45.2...v1.46.2

Changelog: https://github.com/open-telemetry/opentelemetry-python/releases/tag/v1.46.2
---
 pkgs/development/python-modules/opentelemetry-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
index e8a9fc6364c6..91c8ba2a0adc 100644
--- a/pkgs/development/python-modules/opentelemetry-api/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -14,7 +14,7 @@
 let
   self = buildPythonPackage rec {
     pname = "opentelemetry-api";
-    version = "1.45.2";
+    version = "1.46.2";
     pyproject = true;
 
     # to avoid breakage, every package in opentelemetry-python must inherit this version, src, and meta
@@ -22,7 +22,7 @@ let
       owner = "open-telemetry";
       repo = "opentelemetry-python";
       tag = "v${version}";
-      hash = "sha256-Ikcm5BvmMwL8GvaNwZlen55oTesFx9qOyJvEAnT2/r0=";
+      hash = "sha256-YrzKKmbhMvEG9Axp9jcXq5PUAL+bBhVhYqG/hNZQi0c=";
     };
 
     sourceRoot = "${src.name}/opentelemetry-api";
