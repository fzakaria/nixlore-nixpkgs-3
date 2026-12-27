From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-plz: 0.5.0 -> 0.5.1
Date: Sun, 27 Dec 2026 13:31:14 +0000
Message-ID: <608049.patch.c1443ad2b51b@nixpkgs.nixlore.dev>
In-Reply-To: <608049@nixpkgs.nixlore.dev>
References: <608049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608049/commits/c1443ad2b51bc4ec8b479620b4a15558b67699aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/release-plz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/release-plz/package.nix b/pkgs/by-name/re/release-plz/package.nix
index 2d0ddc8ceb8e..147e85220e1c 100644
--- a/pkgs/by-name/re/release-plz/package.nix
+++ b/pkgs/by-name/re/release-plz/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "release-plz";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "release-plz";
     repo = "release-plz";
     rev = "release-plz-v${finalAttrs.version}";
-    hash = "sha256-cTFbPcSpWb9dij3wrN1+dO83vJiOpCpkxBC8n3s+7Wo=";
+    hash = "sha256-ADpvY0UK9IfKRKCOdrA7302QHuvJR4toBEPENA5u1wE=";
   };
 
-  cargoHash = "sha256-FryCnR3CJyMfAxNQy1gKRXdfZ1SsgC3ttYtW2cmN9Ts=";
+  cargoHash = "sha256-PuLDhOqAhCkOmAO4k56lkMRgPN8hHOAxhbUpk1lSoV8=";
 
   nativeBuildInputs = [
     installShellFiles
