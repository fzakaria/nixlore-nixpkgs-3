From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-devedition-unwrapped: 163.0b1 -> 163.0b7
Date: Tue, 29 Dec 2026 23:42:36 +0000
Message-ID: <609200.patch.6e369037722f@nixpkgs.nixlore.dev>
In-Reply-To: <609200@nixpkgs.nixlore.dev>
References: <609200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609200/commits/6e369037722f561458f6b9c9d41abba38865a6a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66f1f722f408cac47f8575108d433a5b1208f93c)
---
 .../browsers/firefox/packages/firefox-devedition.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
index 75acb4383180..b5949740cce4 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
@@ -10,13 +10,13 @@
 buildMozillaMach rec {
   pname = "firefox-devedition";
   binaryName = "firefox-devedition";
-  version = "163.0b1";
+  version = "163.0b7";
   applicationName = "Firefox Developer Edition";
   requireSigning = false;
   branding = "browser/branding/aurora";
   src = fetchurl {
     url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "1fd45843856b00a641307fa0be17974167a9537906f1ea8769a8c0352f5aa494aaabd27ff7976ad6e39ac263547bd20d1c89a628571da96611f918b48f006e70";
+    sha512 = "2ca821c9cf311948ee3590ec8a55d6a9c1b03338e166fd460d00d69fd48fecf24a3e1636716f1430168d089b9ea309d3659eb16e0b08068dd969ca7d4d3becb6";
   };
 
   # buildMozillaMach sets MOZ_APP_REMOTINGNAME during configuration, but
