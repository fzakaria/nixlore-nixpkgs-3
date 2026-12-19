From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/50] home-assistant-custom-lovelace-modules.custom-brand-icons: 2026.12.0 -> 2026.12.2
Date: Sat, 19 Dec 2026 22:24:15 +0000
Message-ID: <604828.patch.7573ccfa0130@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/7573ccfa0130f7ad039607e36cd24c645d01266c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222415.t_P2peEgIl1m9u9MBeOyS5GsdpUyxhN5ycaG6QpkZZM@z>

Diff: https://github.com/elax46/custom-brand-icons/compare/2026.12.0...2026.12.2

Changelog: https://github.com/elax46/custom-brand-icons/releases/tag/2026.12.2
---
 .../custom-lovelace-modules/custom-brand-icons/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
index 8b2a4b8103bb..556cb7cd96fa 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "custom-brand-icons";
-  version = "2026.12.0";
+  version = "2026.12.2";
 
   src = fetchFromGitHub {
     owner = "elax46";
     repo = "custom-brand-icons";
     tag = finalAttrs.version;
-    hash = "sha256-xUQKSm2lHpPmyPrk8jbkQEDHXO0JBeXfwhwqgflDkhs=";
+    hash = "sha256-h2hF+hsgKYXB7YDm//p53sK0MYirYmtbtEnHvMY1Cuo=";
   };
 
-  npmDepsHash = "sha256-RIEX7kEpoMEEuESXJASHlKMVY+L+2n/JRWvoRbSEPjM=";
+  npmDepsHash = "sha256-26rQxTc2hxYbmvd1dGjF52RqnKNEAn+JmbIA9XJCXQY=";
 
   buildPhase = ''
     runHook preBuild
