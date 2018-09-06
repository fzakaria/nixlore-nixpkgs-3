From: "sterfield" <sterfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixing meta, as bot is not happy
Date: Thu, 06 Sep 2018 21:46:37 +0000
Message-ID: <46214.patch.7e274f05f279@nixpkgs.nixlore.dev>
In-Reply-To: <46214@nixpkgs.nixlore.dev>
References: <46214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46214/commits/7e274f05f27909e90c51695fcac9dfb652fecd78
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sickrage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sickrage/default.nix b/pkgs/servers/sickrage/default.nix
index 73c05d550ca5..ae9ea60c44d5 100644
--- a/pkgs/servers/sickrage/default.nix
+++ b/pkgs/servers/sickrage/default.nix
@@ -15,7 +15,7 @@
             description = "Automatic Video Library Manager for TV Shows";
             longDescription = "It watches for new episodes of your favorite shows, and when they are posted it does its magic.";
             homepage = "https://sickrage.github.io/";
-            licence = stdenv.lib.licenses.gpl3;
-            maintainers = "sterfield@gmail.com";
+            license = stdenv.lib.licenses.gpl3;
+            maintainers = ["sterfield@gmail.com"];
         };
     }
