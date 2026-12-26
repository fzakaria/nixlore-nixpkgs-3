From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurralPlugins.road-trip: 0.2.1 -> 0.2.3
Date: Sat, 26 Dec 2026 05:52:17 +0000
Message-ID: <607530.patch.8226207bb7c0@nixpkgs.nixlore.dev>
In-Reply-To: <607530@nixpkgs.nixlore.dev>
References: <607530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607530/commits/8226207bb7c0dfcefe6d2ed34b0334e822fe66e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aurral/plugins.json | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/aurral/plugins.json b/pkgs/by-name/au/aurral/plugins.json
index ef31a9629cc4..aa0f4d6cd489 100644
--- a/pkgs/by-name/au/aurral/plugins.json
+++ b/pkgs/by-name/au/aurral/plugins.json
@@ -1,7 +1,12 @@
 {
-  "tag": "2026-12-13",
-  "hash": "sha256-2tpyqTwKv1HHP90LDJc+Bhpvmtp4kxsGpCRkBWVDeIo=",
+  "tag": "2026-12-21",
+  "hash": "sha256-sWP4zHqd3fY50SF5GO0Qb1Uwp98n34hmFQXfDjvEBRk=",
   "plugins": {
+    "critiquebrainz": {
+      "name": "CritiqueBrainz",
+      "version": "0.1.0",
+      "description": "Reads community reviews from CritiqueBrainz for albums and artists, with a direct link to write your own."
+    },
     "deezer": {
       "name": "Deezer playlists",
       "version": "0.1.0",
@@ -27,9 +32,14 @@
       "version": "0.1.0",
       "description": "Moves finished downloads out of the Library folder into a folder of your own, named the way you name your music."
     },
+    "picard": {
+      "name": "MusicBrainz Picard",
+      "version": "0.1.0",
+      "description": "Sends albums and tracks straight to a running MusicBrainz Picard instance for manual tagging, or opens them on MusicBrainz with Picard's tagger button enabled."
+    },
     "road-trip": {
       "name": "Road Trip",
-      "version": "0.2.1",
+      "version": "0.2.3",
       "description": "Turns Google Maps directions into a playlist as long as the drive, with songs named after the towns you pass and artists from those towns, in the order you reach them."
     },
     "setlists": {
