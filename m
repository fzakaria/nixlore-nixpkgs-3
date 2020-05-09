From: "Colby Cellador" <44584960+ccellado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/php-packages.nix
Date: Sat, 09 May 2020 13:24:41 +0000
Message-ID: <87387.patch.bd5f02af94ad@nixpkgs.nixlore.dev>
In-Reply-To: <87387@nixpkgs.nixlore.dev>
References: <87387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87387/commits/bd5f02af94ad49c0ea8ef802cb1761e0854b208c
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken php mark

Co-authored-by: Elis Hirwing <elis@hirwing.se>
---
 pkgs/top-level/php-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 359b006cb8c4..ca6341834cbf 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -227,6 +227,7 @@ in
         license = licenses.bsd3;
         homepage = "https://phpmd.org/";
         maintainers = teams.php.members;
+        broken = !isPhp74;
       };
     };
  
