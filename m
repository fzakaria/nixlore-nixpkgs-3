From: "Kevin Stone" <1234915+kevinastone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] sofka: 0.43.0 -> 0.44.1
Date: Mon, 21 Dec 2026 21:33:50 +0000
Message-ID: <605724.patch.e1b247125e24@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/e1b247125e2420eda3655b7aba0440fae7da9f5a
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sofka/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sofka/package.nix b/pkgs/by-name/so/sofka/package.nix
index 0fa72d4213aa..edf50577d061 100644
--- a/pkgs/by-name/so/sofka/package.nix
+++ b/pkgs/by-name/so/sofka/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sofka";
-  version = "0.43.0";
+  version = "0.44.1";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nklmilojevic";
     repo = "sofka";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZBmEl8SvCCp5hYhOtORzxZMQtC0H+v/Aw/Fi51vwUlY=";
+    hash = "sha256-MOFtnjO1vTrWmuX8sOh8LE3NaQUPntD5ctmlGMcHwpQ=";
   };
 
-  cargoHash = "sha256-3Xi7v3V5zd/MRQx7mv/wkPf3M2mKFOe4wqALEC0V/bU=";
+  cargoHash = "sha256-+Jho0WTYFnJs1JNT32dhs3J1xceAYBhbFnVVORMWpFw=";
 
   nativeBuildInputs = [
     pkg-config
