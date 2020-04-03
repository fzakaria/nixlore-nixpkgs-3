From: "Michael Millwood" <32425311+NotGate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update libbass
Date: Fri, 03 Apr 2020 00:02:34 +0000
Message-ID: <84143.patch.a5bf5e2db585@nixpkgs.nixlore.dev>
In-Reply-To: <84143@nixpkgs.nixlore.dev>
References: <84143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84143/commits/a5bf5e2db58581469f1a2d297bd6dabbfc814236
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream changed which broke the install for libbass
---
 pkgs/development/libraries/audio/libbass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
index 3552e335feda..1e87f0ee5668 100644
--- a/pkgs/development/libraries/audio/libbass/default.nix
+++ b/pkgs/development/libraries/audio/libbass/default.nix
@@ -9,13 +9,13 @@ let
   allBass = {
     bass = {
       h = "bass.h";
-      version = "2.4.14";
+      version = "2.4.15";
       so = {
         i686_linux = "libbass.so";
         x86_64-linux = "x64/libbass.so";
       };
       urlpath = "bass24-linux.zip";
-      sha256 = "1nyzs08z0djyvz6jx1y9y99y0ksp4sxz9l2x43k1c9irls24xpfy";
+      sha256 = "1z01im0l2ydi608vc0n0c1cfyp1vrh6681zn2zkhg98vvs20y805";
     };
 
     bass_fx = {
