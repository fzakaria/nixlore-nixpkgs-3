From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worktrunk: 0.84.0 -> 0.85.1
Date: Tue, 15 Dec 2026 02:33:52 +0000
Message-ID: <602612.patch.7bedf6f3559d@nixpkgs.nixlore.dev>
In-Reply-To: <602612@nixpkgs.nixlore.dev>
References: <602612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602612/commits/7bedf6f3559de8eaa84a73e677bcd639827ff6d8
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/max-sixty/worktrunk/compare/v0.84.0...v0.85.1
Changelog: https://github.com/max-sixty/worktrunk/blob/v0.85.1/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/wo/worktrunk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index 0f32bcd2a835..5a96c6d660ee 100644
--- a/pkgs/by-name/wo/worktrunk/package.nix
+++ b/pkgs/by-name/wo/worktrunk/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worktrunk";
-  version = "0.84.0";
+  version = "0.85.1";
 
   src = fetchFromGitHub {
     owner = "max-sixty";
     repo = "worktrunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0Mc6Mq7hGDqUYnZvYoVS6zt/Zv7q4F6CE+B9AosPuL4=";
+    hash = "sha256-O/UZ4wruEl4mifOHiBjv6YAzk0sHa5wEL+vrlYe/VXs=";
   };
 
-  cargoHash = "sha256-vtTBbYr4BYR9Sp7x21K83raeKodblhKCgKvN+8ock1k=";
+  cargoHash = "sha256-9eKRH8x0XXjV5asYHG5eAQaZWrSMydlsZYH2hopZD9g=";
 
   cargoBuildFlags = [ "--package=worktrunk" ];
 
