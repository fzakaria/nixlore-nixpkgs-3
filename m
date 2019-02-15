From: "Vladyslav M" <dywedir@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/k6/default.nix
Date: Fri, 15 Feb 2019 12:25:19 +0000
Message-ID: <55824.patch.7d4b124786de@nixpkgs.nixlore.dev>
In-Reply-To: <55824@nixpkgs.nixlore.dev>
References: <55824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55824/commits/7d4b124786de21cae096ed496dc01f53daf4cae5
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: offlinehacker <offlinehacker@users.noreply.github.com>
---
 pkgs/development/tools/k6/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/k6/default.nix b/pkgs/development/tools/k6/default.nix
index c2999747b8c6..cf3b0414c7a3 100644
--- a/pkgs/development/tools/k6/default.nix
+++ b/pkgs/development/tools/k6/default.nix
@@ -18,7 +18,7 @@ buildGoPackage  rec {
   meta = with stdenv.lib; {
     homepage = https://k6.io/;
     description = "A modern load testing tool, using Go and JavaScript";
-    license = licenses.agpl3;
+    license = licenses.agpl3Plus;
     maintainers = with maintainers; [ offline ];
   };
 }
