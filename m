From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] curaLulzbot: 3.6.18 -> 3.6.20
Date: Thu, 26 Sep 2019 01:02:24 +0000
Message-ID: <69442.patch.ff4e64573999@nixpkgs.nixlore.dev>
In-Reply-To: <69442@nixpkgs.nixlore.dev>
References: <69442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69442/commits/ff4e645739990d7ee13109ce802b672f0f3850d0
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates numerous material profiles for recent machines (TAZ Pro, TAZ
Workhorse), and fixes some other minor bugs.  No changes to slicer
engine, firmware, or other dependencies.
---
 pkgs/applications/misc/cura/lulzbot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/cura/lulzbot/default.nix b/pkgs/applications/misc/cura/lulzbot/default.nix
index 2d32d1895f9b..81ce949823d9 100644
--- a/pkgs/applications/misc/cura/lulzbot/default.nix
+++ b/pkgs/applications/misc/cura/lulzbot/default.nix
@@ -27,12 +27,12 @@ let
 in
 python3Packages.buildPythonApplication rec {
   name = "cura-lulzbot-${version}";
-  version = "3.6.18";
+  version = "3.6.20";
 
   src = fetchgit {
     url = https://code.alephobjects.com/source/cura-lulzbot.git;
-    rev = "71f1ac5a2b9f535175a3858a565930348358a9ca";
-    sha256 = "0by06fpxvdgy858lwhsccbmvkdq67j2s1cz8v6jnrnjrsxk7vzka";
+    rev = "df5f905482114194eb1cfb85a7aed851b4a6d32a";
+    sha256 = "1xkqf89anxmy2aw0vr604ln7qsibacgk9l2g8jlf467hja8f0dzq";
   };
 
   format = "other"; # using cmake to build
