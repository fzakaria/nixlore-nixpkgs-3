From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caddy-v2: rename to caddy2
Date: Mon, 02 Dec 2019 17:28:42 +0000
Message-ID: <74843.patch.1da64da0014a@nixpkgs.nixlore.dev>
In-Reply-To: <74843@nixpkgs.nixlore.dev>
References: <74843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74843/commits/1da64da0014aeccf700a00a453bb707729dc60c2
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Konrad Borowski <konrad@borowski.pw>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f190834a54fd..23a318c3a934 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1312,7 +1312,7 @@ in
   });
 
   caddy = callPackage ../servers/caddy { };
-  caddy-v2 = callPackage ../servers/caddy/v2.nix { };
+  caddy2 = callPackage ../servers/caddy/v2.nix { };
   traefik = callPackage ../servers/traefik { };
 
   calamares = libsForQt5.callPackage ../tools/misc/calamares {
