From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update qTox
Date: Thu, 21 May 2015 11:25:30 +0000
Message-ID: <7922.patch.1d32427ff6b7@nixpkgs.nixlore.dev>
In-Reply-To: <7922@nixpkgs.nixlore.dev>
References: <7922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7922/commits/1d32427ff6b7b5eaaab5170da94f5c667cc42db4
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/qtox/default.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/qtox/default.nix b/pkgs/applications/networking/instant-messengers/qtox/default.nix
index 9771f29c770f..936549c804f6 100644
--- a/pkgs/applications/networking/instant-messengers/qtox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/qtox/default.nix
@@ -4,13 +4,13 @@
 let
 
   filteraudio = stdenv.mkDerivation rec {
-    name = "filter_audio-20150128";
+    name = "filter_audio-20150516";
 
     src = fetchFromGitHub {
       owner = "irungentoo";
       repo = "filter_audio";
-      rev = "76428a6cda";
-      sha256 = "0c4wp9a7dzbj9ykfkbsxrkkyy0nz7vyr5map3z7q8bmv9pjylbk9";
+      rev = "612c5a102550c614e4c8f859e753ea64c0b7250c";
+      sha256 = "0bmf8dxnr4vb6y36lvlwqd5x68r4cbsd625kbw3pypm5yqp0n5na";
     };
 
     doCheck = false;
@@ -19,13 +19,13 @@ let
   };
 
 in stdenv.mkDerivation rec {
-  name = "qtox-dev-20150130";
+  name = "qtox-dev-20150519";
 
   src = fetchFromGitHub {
     owner = "tux3";
     repo = "qTox";
-    rev = "7574569b3d";
-    sha256 = "0a7zkhl4w2r5ifzs7vwws2lpplp6q5c4jllyf4ld64njgiz6jzip";
+    rev = "a841224683116e75852d6d2ebc9a9f1dc70ec957";
+    sha256 = "0bq6wdb8y9mxdvb1i77nck36jh2x5cf1rx8wkikgnapq0j911yss";
   };
 
   buildInputs =
