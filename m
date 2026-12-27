From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.mini-graph-card: 0.14.0 -> 0.14.1
Date: Sun, 27 Dec 2026 02:03:00 +0000
Message-ID: <607853.patch.39e4f18d8f3c@nixpkgs.nixlore.dev>
In-Reply-To: <607853@nixpkgs.nixlore.dev>
References: <607853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607853/commits/39e4f18d8f3c295211e1465e008203f0ef12313a
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kalkih/mini-graph-card/compare/v0.14.0...v0.14.1
Changelog: https://github.com/kalkih/mini-graph-card/releases/tag/v0.14.1
---
 .../custom-lovelace-modules/mini-graph-card/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
index 05ec1d2afdf6..6cf18c28f3fe 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "mini-graph-card";
-  version = "0.14.0";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "kalkih";
     repo = "mini-graph-card";
     tag = "v${version}";
-    hash = "sha256-E/QZsTv+u+NZtDkMwOEoKHlYdmoucg/k5jDYM3/PsYk=";
+    hash = "sha256-EULcF7qBZxTnlV7suFFpeQn+ZJfOKpOIlbKN0fysRzo=";
   };
 
   npmDepsHash = "sha256-IUUSsmX7/NEuc0lD0OgkblgXaSBOrVjpt8nY41n1GcI=";
