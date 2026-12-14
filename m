From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurralPlugins.lidarr: 0.3.0 -> 0.4.1
Date: Mon, 14 Dec 2026 10:57:24 +0000
Message-ID: <602278.patch.7b78d0b07d89@nixpkgs.nixlore.dev>
In-Reply-To: <602278@nixpkgs.nixlore.dev>
References: <602278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602278/commits/7b78d0b07d89a07dca7b86610459f1383a9cb69d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aurral/plugins.json | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/aurral/plugins.json b/pkgs/by-name/au/aurral/plugins.json
index 63120b6bbbfa..ef31a9629cc4 100644
--- a/pkgs/by-name/au/aurral/plugins.json
+++ b/pkgs/by-name/au/aurral/plugins.json
@@ -1,17 +1,32 @@
 {
-  "tag": "2026-11-20",
-  "hash": "sha256-lWLLecrk9nvtW3yTEPeFULn2DGUnHFJDsFin3RXDR4s=",
+  "tag": "2026-12-13",
+  "hash": "sha256-2tpyqTwKv1HHP90LDJc+Bhpvmtp4kxsGpCRkBWVDeIo=",
   "plugins": {
+    "deezer": {
+      "name": "Deezer playlists",
+      "version": "0.1.0",
+      "description": "Import public Deezer playlists and keep them in sync."
+    },
     "lidarr": {
       "name": "Lidarr",
-      "version": "0.3.0",
+      "version": "0.4.1",
       "description": "Downloads albums through Lidarr. Lidarr grabs and files each album in its own folder, and Aurral plays it from there."
     },
     "metadata": {
       "name": "Metadata",
-      "version": "0.2.0",
+      "version": "0.2.1",
       "description": "Finishes the tags on new downloads and on albums you choose: embeds the cover, saves lyrics, adds release details from MusicBrainz, cleans out junk tags, and adds ReplayGain."
     },
+    "news": {
+      "name": "Artist news",
+      "version": "0.1.0",
+      "description": "Find recent stories about a Library artist from music publications or your own RSS and Atom feeds."
+    },
+    "organizer": {
+      "name": "Organizer",
+      "version": "0.1.0",
+      "description": "Moves finished downloads out of the Library folder into a folder of your own, named the way you name your music."
+    },
     "road-trip": {
       "name": "Road Trip",
       "version": "0.2.1",
