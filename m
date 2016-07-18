From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix apache license name
Date: Mon, 18 Jul 2016 13:47:38 +0000
Message-ID: <17066.patch.e727c390ef03@nixpkgs.nixlore.dev>
In-Reply-To: <17066@nixpkgs.nixlore.dev>
References: <17066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17066/commits/e727c390ef031cf78fe95272c984acada7f866a1
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/doctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/doctl/default.nix b/pkgs/development/tools/doctl/default.nix
index 48ab40ece7b6..4a7d1bf87e31 100644
--- a/pkgs/development/tools/doctl/default.nix
+++ b/pkgs/development/tools/doctl/default.nix
@@ -16,7 +16,7 @@ buildGoPackage rec {
   meta = {
     description = "A command line tool for DigitalOcean services";
     homepage = "https://github.com/digitalocean/doctl";
-    license = stdenv.lib.licenses.apache2;
+    license = stdenv.lib.licenses.asl20;
     platforms = stdenv.lib.platforms.all;
     maintainers = [ stdenv.lib.maintainers.siddharthist ];
   };
