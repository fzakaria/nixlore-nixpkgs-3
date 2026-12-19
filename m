From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/52] home-assistant-custom-lovelace-modules.mini-graph-card: 0.14.0-dev.4 -> 0.14.0-dev.5
Date: Sat, 19 Dec 2026 22:24:23 +0000
Message-ID: <604828.patch.5113089b9597@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/5113089b95976e7e34f9f3b1964e8f256db594e2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kalkih/mini-graph-card/compare/v0.14.0-dev.4...v0.14.0-dev.5

Changelog: https://github.com/kalkih/mini-graph-card/releases/tag/v0.14.0-dev.5
---
 .../custom-lovelace-modules/mini-graph-card/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
index 32a138e52441..bd4ade945d00 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "mini-graph-card";
-  version = "0.14.0-dev.4";
+  version = "0.14.0-dev.5";
 
   src = fetchFromGitHub {
     owner = "kalkih";
     repo = "mini-graph-card";
     tag = "v${version}";
-    hash = "sha256-2SCrDCNXzpaCSMz9KO8i9XlOWO0ffY+6eQ3VSHKzrl8=";
+    hash = "sha256-t5pqGe2qzJ8P7Y4VtVWi1wcIFpK5BsrvJH4GvBudK6A=";
   };
 
   npmDepsHash = "sha256-IUUSsmX7/NEuc0lD0OgkblgXaSBOrVjpt8nY41n1GcI=";
