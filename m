From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] mpvScripts.mpv-osc-tethys: fix version date
Date: Thu, 21 May 2026 14:28:24 +0000
Message-ID: <522675.patch.48b086e2df4b@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/48b086e2df4b60b81fe15db6d09a6dedb594174e
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Zren/mpv-osc-tethys/commit/c4167f88a0e9944738419e90a71f1f80fba39ccb was made at 2024-04-30
---
 pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix b/pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix
index 974a1a7125ad..fdbda1b31204 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix
@@ -6,7 +6,7 @@
 }:
 buildLua (finalAttrs: {
   pname = "mpv-osc-tethys";
-  version = "0-unstable-2024-08-19";
+  version = "0-unstable-2024-04-30";
 
   scriptPath = "osc_tethys.lua";
   extraScriptsToCopy = [ "mpv_thumbnail_script_server.lua" ];
