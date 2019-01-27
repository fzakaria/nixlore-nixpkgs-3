From: "Alec Snyder" <linuxbash8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] git-town: init at 7.2.0 add allonsy as git-town maintainer
Date: Sun, 27 Jan 2019 21:37:15 +0000
Message-ID: <54732.patch.d7bdff876f4e@nixpkgs.nixlore.dev>
In-Reply-To: <54732@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732/commits/d7bdff876f4edd2bb37b6d4a5517272ce9a7870b
X-GitHub-Login: allonsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/git-town/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
index 3905b6992d8c..97fbfd9a243f 100644
--- a/pkgs/tools/misc/git-town/default.nix
+++ b/pkgs/tools/misc/git-town/default.nix
@@ -18,7 +18,7 @@
     meta = {
       description = "Generic, high-level git support for git-flow workflows";
       homepage = http://www.git-town.com/;
-      maintainers = [ "Originate" "allonsy" ];
+      maintainers = [ stdenv.maintainers.allonsy ];
       license = stdenv.lib.licenses.mit;
     };
   }
