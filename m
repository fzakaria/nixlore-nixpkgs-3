From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/54] home-assistant-custom-lovelace-modules.mushroom: 5.4.0 -> 5.5.0
Date: Sat, 19 Dec 2026 22:24:20 +0000
Message-ID: <604828.patch.b82d0d0824bc@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/b82d0d0824bc861552f8f78610d38d0105f4d1df
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222420.Cq5kzGra1BESAFT195z1d-vd0u0T2XVpBXspFtaFxjI@z>

Diff: https://github.com/piitaya/lovelace-mushroom/compare/v5.4.0...v5.5.0

Changelog: https://github.com/piitaya/lovelace-mushroom/releases/tag/v5.5.0
---
 .../custom-lovelace-modules/mushroom/package.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
index 6f885ff62f68..8e358be37087 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "mushroom";
-  version = "5.4.0";
+  version = "5.5.0";
 
   src = fetchFromGitHub {
     owner = "piitaya";
     repo = "lovelace-mushroom";
     rev = "v${version}";
-    hash = "sha256-4jlzdOW7Kroi48Rz5sfGd56nEiBqSpc0Cj4QcwrCDvY=";
+    hash = "sha256-SbtHzvdq77tHX9CL4RgAQJdMgfj0vpW1AScNJbxBgMQ=";
   };
 
-  npmDepsHash = "sha256-BIBlM/Bs3Jbjyw9FLI5+3e9zJ/qp0oiqh7VzQ4FSlzM=";
+  npmDepsHash = "sha256-+Tecdj5aQfp91i6wWQpBb3oNP6ARRdUeUcGwdpR+Nz4=";
 
   installPhase = ''
     runHook preInstall
