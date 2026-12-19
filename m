From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/55] home-assistant-custom-lovelace-modules.flower-card: 2026.12.0 -> 2026.12.2
Date: Sat, 19 Dec 2026 22:24:16 +0000
Message-ID: <604828.patch.5238b697e60f@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/5238b697e60f7272be04178c4853918b26b78209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222416.ilPwK8kx5cYm2cRjMy-OrR0GTFty2frwBM8KGfLNeH0@z>

Diff: https://github.com/olen/lovelace-flower-card/compare/v2026.12.0...v2026.12.2

Changelog: https://github.com/Olen/lovelace-flower-card/releases/tag/v2026.12.2
---
 .../custom-lovelace-modules/flower-card/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
index 2c587c40a6bb..a5a18c3dac95 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "flower-card";
-  version = "2026.12.0";
+  version = "2026.12.2";
 
   src = fetchFromGitHub {
     owner = "olen";
     repo = "lovelace-flower-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KZX9cb5+Kbt38w6Rqw4y2Qpr1lADuk/19UNGMhVlOJs=";
+    hash = "sha256-4MVR81X79VgKPza+PftLydroqEuMMFN+WH14AFGcnIk=";
   };
 
-  npmDepsHash = "sha256-FUmFHmIlmAE/6PT7iFFQotEMdYEvjQ7UE5Ig4+xo3Lc=";
+  npmDepsHash = "sha256-IRWxmKPXAI4waxgsLmLzBpfrP5EgU7ZsB6x6Q5jeFlQ=";
 
   installPhase = ''
     runHook preInstall
