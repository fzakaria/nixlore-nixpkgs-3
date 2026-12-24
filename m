From: "cubewhy" <qby140326@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osu-lazer-bin: 2026.1215.0 -> 2026.1223.1
Date: Thu, 24 Dec 2026 22:31:01 +0000
Message-ID: <607068.patch.4a953f6acc60@nixpkgs.nixlore.dev>
In-Reply-To: <607068@nixpkgs.nixlore.dev>
References: <607068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607068/commits/4a953f6acc60a2136b705596973e9641d36d7b39
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 107df0893207cb0431fa692b511d985eacfbe6ac)
---
 pkgs/by-name/os/osu-lazer-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
index af7d2815a39e..7959990fd34b 100644
--- a/pkgs/by-name/os/osu-lazer-bin/package.nix
+++ b/pkgs/by-name/os/osu-lazer-bin/package.nix
@@ -10,18 +10,18 @@
 
 let
   pname = "osu-lazer-bin";
-  version = "2026.1215.0";
+  version = "2026.1223.1";
 
   src =
     {
       aarch64-darwin = fetchzip {
         url = "https://github.com/ppy/osu/releases/download/${version}-lazer/osu.app.Apple.Silicon.zip";
-        hash = "sha256-TtK4/rflbob5nz9mLdIBn/y/5A8fdF9U9QtstBVEcQU=";
+        hash = "sha256-FNOcau9sXBQqtwqSkr8ytMuUL5J5b4aSSlSpfcqtuT4=";
         stripRoot = false;
       };
       x86_64-linux = fetchurl {
         url = "https://github.com/ppy/osu/releases/download/${version}-lazer/osu.AppImage";
-        hash = "sha256-I3i85Hi2kJf+fJ/dDJZRpQlFUo9x/kn1ePMfWfnmp40=";
+        hash = "sha256-uDmFdTLuzgD3TICGO4f8knu4GDEsbgyJ2XXeD4PomT0=";
       };
     }
     .${stdenvNoCC.system} or (throw "osu-lazer-bin: ${stdenvNoCC.system} is unsupported.");
