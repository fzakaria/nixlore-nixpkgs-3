From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octoprint-plugins: remove redundant platforms
Date: Mon, 10 Dec 2018 13:22:00 +0000
Message-ID: <51829.patch.6078310d02ba@nixpkgs.nixlore.dev>
In-Reply-To: <51829@nixpkgs.nixlore.dev>
References: <51829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51829/commits/6078310d02baf992b64c587589175b118688a742
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index 2e3bc058280a..9332b60b7a07 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -38,7 +38,6 @@ let
       meta = with stdenv.lib; {
         homepage = https://github.com/donovan6000/M33-Fio;
         description = "OctoPrint plugin for the Micro 3D printer";
-        platforms = platforms.all;
         license = licenses.gpl3;
         maintainers = with maintainers; [ abbradar ];
       };
@@ -60,7 +59,6 @@ let
       meta = with stdenv.lib; {
         homepage = https://github.com/OctoPrint/OctoPrint-MQTT;
         description = "Publish printer status MQTT";
-        platforms = platforms.all;
         license = licenses.agpl3;
         maintainers = with maintainers; [ peterhoeg ];
       };
@@ -80,7 +78,6 @@ let
       meta = with stdenv.lib; {
         homepage = https://github.com/MoonshineSG/OctoPrint-TitleStatus;
         description = "Show printers status in window title";
-        platforms = platforms.all;
         license = licenses.agpl3;
         maintainers = with maintainers; [ abbradar ];
       };
@@ -100,7 +97,6 @@ let
       meta = with stdenv.lib; {
         homepage = https://github.com/jneilliii/Octoprint-STLViewer;
         description = "A simple stl viewer tab for OctoPrint";
-        platforms = platforms.all;
         license = licenses.agpl3;
         maintainers = with maintainers; [ abbradar ];
       };
