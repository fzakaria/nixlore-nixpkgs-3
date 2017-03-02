From: "David Terry" <davidterry@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode: update license
Date: Thu, 02 Mar 2017 23:46:09 +0000
Message-ID: <23410.patch.86299e1ff6bd@nixpkgs.nixlore.dev>
In-Reply-To: <23410@nixpkgs.nixlore.dev>
References: <23410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23410/commits/86299e1ff6bd091a173765070142a4e17d5224b0
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
index a92f8633c3a8..c5f6a07cc32e 100644
--- a/pkgs/applications/editors/vscode/default.nix
+++ b/pkgs/applications/editors/vscode/default.nix
@@ -83,7 +83,7 @@ in
       '';
       homepage = http://code.visualstudio.com/;
       downloadPage = https://code.visualstudio.com/Updates;
-      license = licenses.unfree;
+      license = licenses.mit;
       platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
     };
   }
