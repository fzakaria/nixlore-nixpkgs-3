From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nsss: don't mark as broken
Date: Fri, 17 Apr 2020 02:24:33 +0000
Message-ID: <85417.patch.16d7515a9498@nixpkgs.nixlore.dev>
In-Reply-To: <85417@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417/commits/16d7515a9498616021e2d29a6cf636106617fae7
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed on master
---
 pkgs/development/libraries/nsss/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/nsss/default.nix b/pkgs/development/libraries/nsss/default.nix
index f69c7a4fa170..ad30bfd6f51c 100644
--- a/pkgs/development/libraries/nsss/default.nix
+++ b/pkgs/development/libraries/nsss/default.nix
@@ -29,7 +29,4 @@ buildPackage {
     mv doc $doc/share/doc/nsss/html
     mv examples $doc/share/doc/nsss/examples
   '';
-
-  meta.broken = true;
-
 }
