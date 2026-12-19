From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/54] home-assistant-custom-lovelace-modules.sonos-card: 10.15.1 -> 10.19.0
Date: Sat, 19 Dec 2026 22:24:22 +0000
Message-ID: <604828.patch.fb784bb4e498@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/fb784bb4e49807da38805101fdc535a730234dd2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222422.24aI-w-FDKEy1-0juRd95DKhzRfBRIfrl4hlYGBEnAE@z>

Diff: https://github.com/punxaphil/custom-sonos-card/compare/v10.15.1...v10.19.0

Changelog: https://github.com/punxaphil/custom-sonos-card/releases/tag/v10.19.0
---
 .../custom-lovelace-modules/sonos-card/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
index bbd7b0976538..faea70207fef 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "sonos-card";
-  version = "10.15.1";
+  version = "10.19.0";
 
   src = fetchFromGitHub {
     owner = "punxaphil";
     repo = "custom-sonos-card";
     tag = "v${version}";
-    hash = "sha256-RMm5GiEWqQDGHfWP2Y5GXvgNT70FOKlzzjaCs35/Eb8=";
+    hash = "sha256-mVxX1IY3A/GtHQ4/JGu6moeViCoMOl51pROTbpBxffU=";
   };
 
   postPatch = ''
