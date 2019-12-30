From: "Markus Ankenbrand" <markus@ankenbrand.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbass: 2.4.14 -> 2.4.15
Date: Mon, 30 Dec 2019 12:57:14 +0000
Message-ID: <76692.patch.049968223252@nixpkgs.nixlore.dev>
In-Reply-To: <76692@nixpkgs.nixlore.dev>
References: <76692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76692/commits/04996822325249a620d44e9b40937499def27c26
X-GitHub-Login: iimog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/libbass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
index 3552e335feda..705609736ffe 100644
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
+      sha256 = "098vazhm7shnjxglzdrbwj68bpp0simn25vyjjz7l1f6ymrmia35";
     };
 
     bass_fx = {
