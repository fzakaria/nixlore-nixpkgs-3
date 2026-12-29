From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proc-cli: 2.5.0 -> 2.6.0
Date: Tue, 29 Dec 2026 04:46:45 +0000
Message-ID: <608804.patch.27da46e16c47@nixpkgs.nixlore.dev>
In-Reply-To: <608804@nixpkgs.nixlore.dev>
References: <608804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608804/commits/27da46e16c47def7fef88a6cc896ed1efaf2bc10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proc-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proc-cli/package.nix b/pkgs/by-name/pr/proc-cli/package.nix
index b7987eea5d6c..216e637d8bea 100644
--- a/pkgs/by-name/pr/proc-cli/package.nix
+++ b/pkgs/by-name/pr/proc-cli/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proc-cli";
-  version = "2.5.0";
+  version = "2.6.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "yazeed";
     repo = "proc-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-msIAhJOSD2tEXkqQD4+Bj11yiR4q6ShHkbsbtC0S23Q=";
+    hash = "sha256-uocDhV2mbv7mVHzIo7VbQk6FA3XFqdX0YnLyXRiD8Lw=";
   };
 
-  cargoHash = "sha256-WbluSwCzU+gQnQ3rAR2LGG4/DyeTnb6UEfzOLNsX0Rk=";
+  cargoHash = "sha256-lKwYKLUT+DAQTJhOGwJ0uXhCCrJnmeWEkTOAOWmeruI=";
 
   nativeBuildInputs = [ installShellFiles ];
 
