From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxvg: 0.0.10 -> 0.0.11
Date: Fri, 25 Dec 2026 09:54:34 +0000
Message-ID: <607163.patch.b2fb4f2c593c@nixpkgs.nixlore.dev>
In-Reply-To: <607163@nixpkgs.nixlore.dev>
References: <607163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607163/commits/b2fb4f2c593c43525e1e677b15e80356ed956331
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxvg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxvg/package.nix b/pkgs/by-name/ox/oxvg/package.nix
index e69685f385d8..0497b9b6eddd 100644
--- a/pkgs/by-name/ox/oxvg/package.nix
+++ b/pkgs/by-name/ox/oxvg/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxvg";
-  version = "0.0.10";
+  version = "0.0.11";
   __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-rx0/yyUPcRlazQteY5kmBGba7f21wvcglTMLA+13Uv0=";
+    hash = "sha256-t06Dt7WundRI06bes97GVwqDqVIi347pNfbSFaAAGr4=";
   };
 
-  cargoHash = "sha256-aVd37ZxxCcsKaELSS/+iEC434WDecOe3zrB2D0HtfNA=";
+  cargoHash = "sha256-YSEFdbdil/MjGrrsdop81MCYeEPIcgT0u3KYjP5FP2k=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
