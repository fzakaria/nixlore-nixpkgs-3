From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headplane: 0.8.3 -> 0.8.4
Date: Sun, 27 Dec 2026 02:17:56 +0000
Message-ID: <607863.patch.ae502a869f33@nixpkgs.nixlore.dev>
In-Reply-To: <607863@nixpkgs.nixlore.dev>
References: <607863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607863/commits/ae502a869f3308770dbe89d3596bb0397d76194f
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tale/headplane/compare/v0.8.3...v0.8.4

Changelog: https://github.com/tale/headplane/releases/tag/v0.8.4
---
 pkgs/by-name/he/headplane/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
index 5070e3d39fab..5f6717e936ba 100644
--- a/pkgs/by-name/he/headplane/package.nix
+++ b/pkgs/by-name/he/headplane/package.nix
@@ -13,14 +13,14 @@
 }:
 let
   pname = "headplane";
-  version = "0.8.3";
+  version = "0.8.4";
   goVendorHash = "sha256-Unjq1QCckuY+xO4HLaNfMJbsjSSv9WYAYeb5OqOR/P0=";
   pnpmDepsHash = "sha256-EbEmOdc9OnhHnOO3iFafIcjRfxqXiWZBJ2yI25hnABY=";
   src = fetchFromGitHub {
     owner = "tale";
     repo = "headplane";
     tag = "v${version}";
-    hash = "sha256-aZIQcXEq5RRNCYncmPJ1GWfkomz/tp245QtF7clD4x8=";
+    hash = "sha256-BmEmrti0fv03EdRW7IYFZecGN4Bky6PcOF2O2636uv0=";
   };
 
   headplaneSshWasm = buildGo127Module {
