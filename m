From: "Alec Snyder" <linuxbash8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] git-town: init at 7.2.0 various cleanup
Date: Sun, 27 Jan 2019 21:37:18 +0000
Message-ID: <54732.patch.f12c2b7f03d1@nixpkgs.nixlore.dev>
In-Reply-To: <54732@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732/commits/f12c2b7f03d18decdef4d389f8c52c7f9a2eb943
X-GitHub-Login: allonsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/git-town/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
index e53f1e19b22e..919b1e0f5304 100644
--- a/pkgs/tools/misc/git-town/default.nix
+++ b/pkgs/tools/misc/git-town/default.nix
@@ -19,7 +19,7 @@
       description = "Generic, high-level git support for git-flow workflows";
       homepage = http://www.git-town.com/;
       maintainers = with maintainers; [ allonsy ];
-      license = stdenv.lib.licenses.mit;
+      license = licenses.mit;
     };
   }
 
