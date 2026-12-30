From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaq: 3.2.0 -> 3.3.0
Date: Wed, 30 Dec 2026 10:01:32 +0000
Message-ID: <609374.patch.d874e3f6fd7c@nixpkgs.nixlore.dev>
In-Reply-To: <609374@nixpkgs.nixlore.dev>
References: <609374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609374/commits/d874e3f6fd7cf618b5cfbffbc02139be8a6f31c2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/01mf02/jaq/compare/v3.2.0...v3.3.0

Changelog: https://github.com/01mf02/jaq/releases/tag/v3.3.0
---
 pkgs/by-name/ja/jaq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jaq/package.nix b/pkgs/by-name/ja/jaq/package.nix
index c4ddd1e6a628..1dbb07c4cd45 100644
--- a/pkgs/by-name/ja/jaq/package.nix
+++ b/pkgs/by-name/ja/jaq/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jaq";
-  version = "3.2.0";
+  version = "3.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "01mf02";
     repo = "jaq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1WFGrORD70f9cB34p0pwcOHiqMR5DfdccoxANqkibzk=";
+    hash = "sha256-3tz+VPFntftXVU0ltivvPjCm6sfq4dRsLcgJSxyl2bs=";
   };
 
-  cargoHash = "sha256-Fpeu6NX9zRX4rAVN9F/zQJE6FX7DHCiMFImIFlsKYqo=";
+  cargoHash = "sha256-E8+iBBZpxXgkKd8PmdPrV97Uk+vNUOKgFEyc3zJuMcg=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
