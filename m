From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dart.flutter_vodozemac: add 0.10.0 version
Date: Fri, 25 Dec 2026 23:00:48 +0000
Message-ID: <607431.patch.42d3e9525b42@nixpkgs.nixlore.dev>
In-Reply-To: <607431@nixpkgs.nixlore.dev>
References: <607431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607431/commits/42d3e9525b42e043f92f93bfade37bdac118a2cd
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225230048.S7t8AmDTP_spGBKOhU32nTaRW_HRvcIpAmrBceeiUr4@z>

changelog: https://github.com/famedly/dart-vodozemac/compare/0.8.1..v0.10.0
---
 .../dart/package-source-builders/flutter_vodozemac/default.nix   | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/default.nix
index 01215c77888b..250c24be9030 100644
--- a/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/default.nix
@@ -22,6 +22,7 @@ let
         _0_5_0 = "sha256-eKKrcroV2yl/FV2WmgZWFPO5MPAGz0xCvpr0fgIuGZ4=";
         _0_7_1 = "sha256-KsOyQyz9TqcmkHwuf3iA0NQU+pOOtoBVKv1AxZCjxnw=";
         _0_8_1 = "sha256-F2p3kD0MbBaT3Mc/aKoIYP1tfX/DxHuZSY3Z8EPco0k=";
+        _0_10_0 = "sha256-34u7EA8cavlYHGCWUm62ElupeI/xZWBsks5pUOmZr78=";
       }
       .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version)} or (throw ''
         Unsupported version of pub 'flutter_vodozemac': '${version}'
