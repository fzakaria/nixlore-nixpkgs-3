From: "Hugo Reeves" <hugo@hugoreeves.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] joplin-desktop: add maintainer hugoreeves, change homepage
Date: Sun, 19 Apr 2020 07:02:52 +0000
Message-ID: <85536.patch.9301b2c95d34@nixpkgs.nixlore.dev>
In-Reply-To: <85536@nixpkgs.nixlore.dev>
References: <85536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85536/commits/9301b2c95d34aca5d355494ca1d0ce3085663bf5
X-GitHub-Login: asheshambasta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/joplin-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
index 11dd176b7c1f..5787836487b4 100644
--- a/pkgs/applications/misc/joplin-desktop/default.nix
+++ b/pkgs/applications/misc/joplin-desktop/default.nix
@@ -40,9 +40,9 @@ in appimageTools.wrapType2 rec {
       applications directly or from your own text editor. The notes are in
       Markdown format.
     '';
-    homepage = "https://joplin.cozic.net/";
+    homepage = "https://joplinapp.org";
     license = licenses.mit;
-    maintainers = with maintainers; [ rafaelgg raquelgb ];
+    maintainers = with maintainers; [ hugoreeves rafaelgg raquelgb ];
     platforms = [ "x86_64-linux" ];
   };
 }
