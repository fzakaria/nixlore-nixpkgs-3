From: "suorcd" <github@bobot.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angie: 1.12.6 -> 1.12.8
Date: Thu, 17 Dec 2026 01:01:47 +0000
Message-ID: <603468.patch.88715ed3988c@nixpkgs.nixlore.dev>
In-Reply-To: <603468@nixpkgs.nixlore.dev>
References: <603468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603468/commits/88715ed3988c10e368105f0b09e387f491d8ae9f
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Hermes Agent (deepseek-v4.1-flash)
---
 pkgs/servers/http/angie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index 861a6e6b3aaf..bd564c7103da 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -9,11 +9,11 @@
 
 callPackage ../nginx/generic.nix args rec {
   pname = "angie";
-  version = "1.12.6";
+  version = "1.12.8";
 
   src = fetchurl {
     url = "https://download.angie.software/files/angie-${version}.tar.gz";
-    hash = "sha256-blh1qeQlEZ8mSZh27BARX9hNLmMvQh4pnbAULDHWsV4=";
+    hash = "sha256-vCDNbcsMMKcrJemBYbxNloCh3bTbIkwNMGLrAIQoxsw=";
   };
 
   configureFlags = lib.optionals withAcme [
