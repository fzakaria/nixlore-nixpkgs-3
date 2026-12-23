From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.mini-graph-card: 0.14.0-dev.4 -> 0.14.0
Date: Wed, 23 Dec 2026 21:02:29 +0000
Message-ID: <606634.patch.52d0530c5bfa@nixpkgs.nixlore.dev>
In-Reply-To: <606634@nixpkgs.nixlore.dev>
References: <606634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606634/commits/52d0530c5bfa37c73b55a9c7f47c4bb44322830c
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kalkih/mini-graph-card/compare/v0.14.0-dev.4...v0.14.0

Changelog: https://github.com/kalkih/mini-graph-card/releases/tag/v0.14.0
---
 .../custom-lovelace-modules/mini-graph-card/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
index 32a138e52441..05ec1d2afdf6 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "mini-graph-card";
-  version = "0.14.0-dev.4";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "kalkih";
     repo = "mini-graph-card";
     tag = "v${version}";
-    hash = "sha256-2SCrDCNXzpaCSMz9KO8i9XlOWO0ffY+6eQ3VSHKzrl8=";
+    hash = "sha256-E/QZsTv+u+NZtDkMwOEoKHlYdmoucg/k5jDYM3/PsYk=";
   };
 
   npmDepsHash = "sha256-IUUSsmX7/NEuc0lD0OgkblgXaSBOrVjpt8nY41n1GcI=";
