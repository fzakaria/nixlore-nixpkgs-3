From: "RudiOnTheAir" <newsletter@schwoon.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stereotool: 10.71 -> 10.75
Date: Fri, 01 Jan 2027 22:19:13 +0000
Message-ID: <610319.patch.7ee8c5c14c33@nixpkgs.nixlore.dev>
In-Reply-To: <610319@nixpkgs.nixlore.dev>
References: <610319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610319/commits/7ee8c5c14c3345292d7a601892bfb16250a65f95
X-GitHub-Login: RudiOnTheAir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (Claude Sonnet 5.6)
---
 pkgs/by-name/st/stereotool/package.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
index 5b9f743539c1..fc4e35331265 100644
--- a/pkgs/by-name/st/stereotool/package.nix
+++ b/pkgs/by-name/st/stereotool/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation rec {
   pname = "stereotool";
-  version = "10.71";
+  version = "10.75";
 
   srcs =
     let
@@ -39,19 +39,19 @@ stdenv.mkDerivation rec {
           (fetchurl {
             name = "alsa";
             url = "https://download.thimeo.com/stereo_tool_gui_64_${versionNoPoint}";
-            hash = "sha256-YDrB7MX2EbG9Eknx5XlOAaW/2sPTZzPIGXzFcwKGqK8=";
+            hash = "sha256-6wNkL8gGXnodHKcGqgcoYePt8Wn0R2DW/yiY+uzLalU=";
           })
           # Jack version for 64bits.
           (fetchurl {
             name = "jack";
             url = "https://download.thimeo.com/stereo_tool_gui_jack_64_${versionNoPoint}";
-            hash = "sha256-YDrB7MX2EbG9Eknx5XlOAaW/2sPTZzPIGXzFcwKGqK8=";
+            hash = "sha256-6wNkL8gGXnodHKcGqgcoYePt8Wn0R2DW/yiY+uzLalU=";
           })
           # Cmd version for 64bits
           (fetchurl {
             name = "cmd";
             url = "https://download.thimeo.com/stereo_tool_cmd_64_${versionNoPoint}";
-            hash = "sha256-+hm8G5jwgFqDzy7BsYSfJh3x9asx7voc4NdIqkBDGmE=";
+            hash = "sha256-Wcmwo2M7XOYA6W6cKDHJU1HvQMfnOnPggwjt6kzmdjc=";
           })
         ];
         # Sources if the system is aarch64-linux
@@ -59,17 +59,17 @@ stdenv.mkDerivation rec {
           (fetchurl {
             name = "alsa";
             url = "https://download.thimeo.com/stereo_tool_gui_pi2_64_${versionNoPoint}";
-            hash = "sha256-nr3VlRpWELe4vlaKenPa3ZtOHjD66BXbGDd2WjTI70E=";
+            hash = "sha256-kfGl6CW4jzjasoco9RmksNCfTiniDrA3xwMO5WKF7ow=";
           })
           (fetchurl {
             name = "jack";
             url = "https://download.thimeo.com/stereo_tool_gui_jack_pi2_64_${versionNoPoint}";
-            hash = "sha256-nr3VlRpWELe4vlaKenPa3ZtOHjD66BXbGDd2WjTI70E=";
+            hash = "sha256-kfGl6CW4jzjasoco9RmksNCfTiniDrA3xwMO5WKF7ow=";
           })
           (fetchurl {
             name = "cmd";
             url = "https://download.thimeo.com/stereo_tool_pi2_64_${versionNoPoint}";
-            hash = "sha256-QyJ/BulqWEIpGfbd6qGT4ejOtdVJ0/M2pEvJasRZUNE=";
+            hash = "sha256-sfR/bEf2g1IAgteALkx8S21dpdKrsSqW8P6Q5fex9vs=";
           })
         ];
         # Sources if the system is aarch32-linux
@@ -77,17 +77,17 @@ stdenv.mkDerivation rec {
           (fetchurl {
             name = "alsa";
             url = "https://download.thimeo.com/stereo_tool_gui_pi2_${versionNoPoint}";
-            hash = "sha256-ryw4m08Ru2GI/Wq0UZwjmect7OAHaftfy+0J1S1bYh8=";
+            hash = "sha256-Batscgnpw4p3frGZb/juTSOjGAwYeabtrEpQ2LGl4P4=";
           })
           (fetchurl {
             name = "jack";
             url = "https://download.thimeo.com/stereo_tool_gui_jack_pi2_${versionNoPoint}";
-            hash = "sha256-ryw4m08Ru2GI/Wq0UZwjmect7OAHaftfy+0J1S1bYh8=";
+            hash = "sha256-Batscgnpw4p3frGZb/juTSOjGAwYeabtrEpQ2LGl4P4=";
           })
           (fetchurl {
             name = "cmd";
             url = "https://download.thimeo.com/stereo_tool_pi2_${versionNoPoint}";
-            hash = "sha256-l9VWraDHJXfNJVb8/VvHENvdknT6ccPBmt/mGlwND00=";
+            hash = "sha256-vWnP9C6rTOQrvKSzEYJZ9B6RzvMfNJGYdwLULWLQNe4=";
           })
         ];
         # Sources if the system is 32bits i686
@@ -96,17 +96,17 @@ stdenv.mkDerivation rec {
             # The name is the name of this source in the build directory
             name = "alsa";
             url = "https://download.thimeo.com/stereo_tool_gui_${versionNoPoint}";
-            hash = "sha256-OnGn/OUkXFZ4SnmibpF/0kxeq8YZIWMMVafy6i96GeA=";
+            hash = "sha256-5k0e6/6ClC4IYGNVkYuSQEj8M8w7lKT4TfK0/xDPh3U=";
           })
           (fetchurl {
             name = "jack";
             url = "https://download.thimeo.com/stereo_tool_gui_jack_${versionNoPoint}";
-            hash = "sha256-OnGn/OUkXFZ4SnmibpF/0kxeq8YZIWMMVafy6i96GeA=";
+            hash = "sha256-5k0e6/6ClC4IYGNVkYuSQEj8M8w7lKT4TfK0/xDPh3U=";
           })
           (fetchurl {
             name = "cmd";
             url = "https://download.thimeo.com/stereo_tool_cmd_${versionNoPoint}";
-            hash = "sha256-GDpfSeL14XkvroIF6pm5CzNYiEz/v5uzfyjw+7K1idE=";
+            hash = "sha256-+reucs90PJfhJ5SScx8RwhzRUsgv73c+Smpzh8Wzyec=";
           })
         ];
       }
