From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worktrunk: 0.84.0 -> 0.86.0
Date: Fri, 01 Jan 2027 05:14:04 +0000
Message-ID: <610056.patch.e6daa8310ec7@nixpkgs.nixlore.dev>
In-Reply-To: <610056@nixpkgs.nixlore.dev>
References: <610056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610056/commits/e6daa8310ec7b6e92d0934903aa046763c993b0c
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/max-sixty/worktrunk/compare/v0.84.0...v0.86.0
Changelog: https://github.com/max-sixty/worktrunk/blob/v0.86.0/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/wo/worktrunk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index 0f32bcd2a835..19d7e7ac832a 100644
--- a/pkgs/by-name/wo/worktrunk/package.nix
+++ b/pkgs/by-name/wo/worktrunk/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worktrunk";
-  version = "0.84.0";
+  version = "0.86.0";
 
   src = fetchFromGitHub {
     owner = "max-sixty";
     repo = "worktrunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0Mc6Mq7hGDqUYnZvYoVS6zt/Zv7q4F6CE+B9AosPuL4=";
+    hash = "sha256-na/C5hbU79DGa8apJF6xsZo5aDo/b1f1m1Ygp96ThX4=";
   };
 
-  cargoHash = "sha256-vtTBbYr4BYR9Sp7x21K83raeKodblhKCgKvN+8ock1k=";
+  cargoHash = "sha256-o94TEMU9LhjGWnlWabUUtkgQhooduz0V20Ba4gbfETM=";
 
   cargoBuildFlags = [ "--package=worktrunk" ];
 
