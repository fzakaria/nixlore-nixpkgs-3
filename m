From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.skipsilence: 0-unstable-2025-09-06 -> 0-unstable-2026-12-23
Date: Mon, 28 Dec 2026 21:25:51 +0000
Message-ID: <608668.patch.0faedadb2ef5@nixpkgs.nixlore.dev>
In-Reply-To: <608668@nixpkgs.nixlore.dev>
References: <608668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608668/commits/0faedadb2ef5b1bd8df011f448353c7e9ba0405d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/skipsilence.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/skipsilence.nix b/pkgs/by-name/mp/mpv/scripts/skipsilence.nix
index b872bd8ff478..5f1284899982 100644
--- a/pkgs/by-name/mp/mpv/scripts/skipsilence.nix
+++ b/pkgs/by-name/mp/mpv/scripts/skipsilence.nix
@@ -7,13 +7,13 @@
 
 buildLua {
   pname = "mpv-skipsilence";
-  version = "0-unstable-2025-09-06";
+  version = "0-unstable-2026-12-23";
 
   src = fetchFromGitHub {
     owner = "ferreum";
     repo = "mpv-skipsilence";
-    rev = "75e1334e513682f0ece6790c614c1fcbd82257cc";
-    hash = "sha256-XmrVZRJAQctIiuznw/fQzs+9+QKOyTnJI2JOEWBWnVA=";
+    rev = "c1f5af55bb5528dc5d65b7945bf9d383d61e2592";
+    hash = "sha256-zosb/DNvSTb3EHPIbkhO3cxu+AoThMKSImAS8+AZ52E=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
