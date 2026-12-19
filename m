From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/55] home-assistant-custom-lovelace-modules.light-entity-card: 7.0.0 -> 7.0.1
Date: Sat, 19 Dec 2026 22:24:19 +0000
Message-ID: <604828.patch.d50b0ef3b7b5@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/d50b0ef3b7b5fe79e878b2446d1563c1473885c0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222419.jvS7xwbhjd5oqTE0Q0aGzVB7DH102kBruuUi2yUZAMk@z>

Diff: https://github.com/ljmerza/light-entity-card/compare/v7.0.0...v7.0.1

Changelog: https://github.com/ljmerza/light-entity-card/releases/tag/v7.0.1
---
 .../custom-lovelace-modules/light-entity-card/package.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
index 531ecf50bfa0..9bf1f5470e89 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "light-entity-card";
-  version = "7.0.0";
+  version = "7.0.1";
 
   src = fetchFromGitHub {
     owner = "ljmerza";
     repo = "light-entity-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pyQLSxsOGBLvfwTksWuGimGzjFz4Kl+3HnIIseYO5Hs=";
+    hash = "sha256-rX5puoKi0FD6b8bi0F1SVuZvQCgNfBw0gzDlXwMtz88=";
   };
 
-  npmDepsHash = "sha256-pOlNe8coQcIN4rimglLj0tqDNzNyVbsGW2+oUMtql5I=";
+  npmDepsHash = "sha256-xpuqpjPcD7S8gjEB1KTEn12hHVGSgPSX8bAK200mE0s=";
 
   installPhase = ''
     runHook preInstall
