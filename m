From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osu-lazer-bin: 2026.1223.1 -> 2026.1231.0
Date: Sat, 02 Jan 2027 11:19:11 +0000
Message-ID: <610516.patch.698f087b2307@nixpkgs.nixlore.dev>
In-Reply-To: <610516@nixpkgs.nixlore.dev>
References: <610516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610516/commits/698f087b23070fe1d391efeef7266b5c9811e922
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-lazer-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
index 7959990fd34b..311a27a59a2d 100644
--- a/pkgs/by-name/os/osu-lazer-bin/package.nix
+++ b/pkgs/by-name/os/osu-lazer-bin/package.nix
@@ -10,18 +10,18 @@
 
 let
   pname = "osu-lazer-bin";
-  version = "2026.1223.1";
+  version = "2026.1231.0";
 
   src =
     {
       aarch64-darwin = fetchzip {
         url = "https://github.com/ppy/osu/releases/download/${version}-lazer/osu.app.Apple.Silicon.zip";
-        hash = "sha256-FNOcau9sXBQqtwqSkr8ytMuUL5J5b4aSSlSpfcqtuT4=";
+        hash = "sha256-QeJbvusPR3syy0ISM7cFCHvakTqTaEN7EYa9JDJi5/g=";
         stripRoot = false;
       };
       x86_64-linux = fetchurl {
         url = "https://github.com/ppy/osu/releases/download/${version}-lazer/osu.AppImage";
-        hash = "sha256-uDmFdTLuzgD3TICGO4f8knu4GDEsbgyJ2XXeD4PomT0=";
+        hash = "sha256-EB1/zxVEW+QDMAZkyeWyfSmFga0vTNkjmZRFNjc04No=";
       };
     }
     .${stdenvNoCC.system} or (throw "osu-lazer-bin: ${stdenvNoCC.system} is unsupported.");
