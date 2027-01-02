From: "suorcd" <github@bobot.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angie: 1.12.5 -> 1.12.8
Date: Sat, 02 Jan 2027 16:54:47 +0000
Message-ID: <610677.patch.d8b45f261c1f@nixpkgs.nixlore.dev>
In-Reply-To: <610677@nixpkgs.nixlore.dev>
References: <610677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610677/commits/d8b45f261c1f0e9d8cb9900e3d1bb883fc6ea02b
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Hermes Agent (deepseek-v4.1-flash)
---
 pkgs/servers/http/angie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index f578ac17d3d6..bd564c7103da 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -9,11 +9,11 @@
 
 callPackage ../nginx/generic.nix args rec {
   pname = "angie";
-  version = "1.12.5";
+  version = "1.12.8";
 
   src = fetchurl {
     url = "https://download.angie.software/files/angie-${version}.tar.gz";
-    hash = "sha256-CTDlaHGYRuyeY7DeBnO7kC5m+3Z55Kxt5JXCf158n5k=";
+    hash = "sha256-vCDNbcsMMKcrJemBYbxNloCh3bTbIkwNMGLrAIQoxsw=";
   };
 
   configureFlags = lib.optionals withAcme [
