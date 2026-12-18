From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tgrep: 1.2.9 -> 1.3.2
Date: Fri, 18 Dec 2026 03:57:53 +0000
Message-ID: <604051.patch.ee28223d46b2@nixpkgs.nixlore.dev>
In-Reply-To: <604051@nixpkgs.nixlore.dev>
References: <604051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604051/commits/ee28223d46b2890bdd5dfed9933281883f6cc656
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/microsoft/tgrep/releases/tag/v1.3.2

Assisted-by: Claude Code
---
 pkgs/by-name/tg/tgrep/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index c4dc463fcc5f..0db9bd240c55 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tgrep";
-  version = "1.2.9";
+  version = "1.3.2";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "microsoft";
     repo = "tgrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-beAyi8/3kozordVSynT0DI+hWQgtod4BbLaNQszYm5Y=";
+    hash = "sha256-fZt5wI/liW4BCIj1SO6ikwiIx/l/CCEHMCjzcBhqyzM=";
   };
 
-  cargoHash = "sha256-ffkii2n7+s3B8HOdJFOeZd2WhEzaT+50zUeq+yA9dBI=";
+  cargoHash = "sha256-pwqOwZlJzMY8uRYMxFQ00oMaw/jCBpBeVurIdXWLBNg=";
 
   nativeBuildInputs = [ pkg-config ];
 
