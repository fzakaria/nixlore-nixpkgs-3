From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.apexcharts-card: 2.2.4 -> 3.0.0
Date: Fri, 04 Dec 2026 20:37:50 +0000
Message-ID: <597644.patch.c4eeb805cc4b@nixpkgs.nixlore.dev>
In-Reply-To: <597644@nixpkgs.nixlore.dev>
References: <597644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597644/commits/c4eeb805cc4bc2fd68252792711f19f34cea1247
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/apexcharts-card/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
index 5ae69f19dbf1..7ec23179f7d3 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "apexcharts-card";
-  version = "2.2.4";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "RomRider";
     repo = "apexcharts-card";
     rev = "v${version}";
-    hash = "sha256-wsd8609e/T3Q7NgpgJSQCth8wsObxvtimUvVe8giBxs=";
+    hash = "sha256-i0C1vsyukUrzgswpb/PCcXOVy2TUD9LLPzMrTWRLAZE=";
   };
 
-  npmDepsHash = "sha256-mdVLudInGfHXvz6NVzifGAOOA3wpOB4Czbjxsa+sEyQ=";
+  npmDepsHash = "sha256-VX4Pl9+NTany/Iwf2HebsNtnH3OimL9x8HWM8RKvVSY=";
 
   installPhase = ''
     runHook preInstall
