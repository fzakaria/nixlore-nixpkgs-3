From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headplane: 0.8.2 -> 0.8.3
Date: Fri, 18 Dec 2026 00:00:33 +0000
Message-ID: <604009.patch.fb0c0b94ab71@nixpkgs.nixlore.dev>
In-Reply-To: <604009@nixpkgs.nixlore.dev>
References: <604009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604009/commits/fb0c0b94ab715b9ddd0c267f3d321bc7cd57561e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tale/headplane/compare/v0.8.2...v0.8.3

Changelog: https://github.com/tale/headplane/releases/tag/v0.8.3
---
 pkgs/by-name/he/headplane/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
index ec1317096e5f..5070e3d39fab 100644
--- a/pkgs/by-name/he/headplane/package.nix
+++ b/pkgs/by-name/he/headplane/package.nix
@@ -13,14 +13,14 @@
 }:
 let
   pname = "headplane";
-  version = "0.8.2";
+  version = "0.8.3";
   goVendorHash = "sha256-Unjq1QCckuY+xO4HLaNfMJbsjSSv9WYAYeb5OqOR/P0=";
   pnpmDepsHash = "sha256-EbEmOdc9OnhHnOO3iFafIcjRfxqXiWZBJ2yI25hnABY=";
   src = fetchFromGitHub {
     owner = "tale";
     repo = "headplane";
     tag = "v${version}";
-    hash = "sha256-U9nH7PKswmF/Um55LOVlz1TR6Vy8dn8+ORKWlw1N1sc=";
+    hash = "sha256-aZIQcXEq5RRNCYncmPJ1GWfkomz/tp245QtF7clD4x8=";
   };
 
   headplaneSshWasm = buildGo127Module {
