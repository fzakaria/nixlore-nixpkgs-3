From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] kde5.kcontacts: init at 5.2.2
Date: Sun, 26 Jun 2016 23:31:38 +0000
Message-ID: <16537.patch.24b5c06aa22c@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537/commits/24b5c06aa22cd54930d5a091037b2419df66904e
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications-16.04/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/kde-5/applications-16.04/default.nix b/pkgs/desktops/kde-5/applications-16.04/default.nix
index 888cbc42c6c5..c4300402e063 100644
--- a/pkgs/desktops/kde-5/applications-16.04/default.nix
+++ b/pkgs/desktops/kde-5/applications-16.04/default.nix
@@ -50,7 +50,7 @@ let
     kcalcore = callPackage ./kcalcore.nix {};
     kcalutils = callPackage ./kcalutils.nix {};
     kcolorchooser = callPackage ./kcolorchooser.nix {};
-    kcontacts = callPackage ./kcontacts {};
+    kcontacts = callPackage ./kcontacts.nix {};
     kdegraphics-thumbnailers = callPackage ./kdegraphics-thumbnailers.nix {};
     kdenetwork-filesharing = callPackage ./kdenetwork-filesharing.nix {};
     kdgantt2 = callPackage ./kdgantt2.nix {};
