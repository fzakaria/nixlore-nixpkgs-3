From: "Martin Lavoie" <broemartino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Typo in bitbucket-cli expression
Date: Tue, 08 Jul 2014 23:18:06 +0000
Message-ID: <3215.patch.05f7391881db@nixpkgs.nixlore.dev>
In-Reply-To: <3215@nixpkgs.nixlore.dev>
References: <3215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3215/commits/05f7391881db8ad047c739a47890ccbbac39ee44
X-GitHub-Login: refnil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d36f520eb3d8..0f785d235f46 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -793,7 +793,7 @@ rec {
     meta = with stdenv.lib; {
       description = "Bitbucket command line interface";
       homepage = "https://bitbucket.org/zhemao/bitbucket-cli";
-      mainteners = [ mainteners.refnil ];
+      maintainers = [ maintainers.refnil ];
     };
   };
 
