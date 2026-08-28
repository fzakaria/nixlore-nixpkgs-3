From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] home-assistant-custom-components.gtfs-realtime: 0.4.14 -> 0.4.15
Date: Fri, 28 Aug 2026 20:55:21 +0000
Message-ID: <557507.patch.caa848d00126@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/caa848d001268eaeca95ade6a7ade845d48e7a95
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205521.e6Ce7iXh8P1VV7SPQLgsbZ4Y8yU-7NoRgWj6ry61iVI@z>

---
 .../custom-components/gtfs-realtime/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
index b640011eaf22..7ba852f92f49 100644
--- a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
@@ -13,13 +13,13 @@
 buildHomeAssistantComponent rec {
   owner = "bcpearce";
   domain = "gtfs_realtime";
-  version = "0.4.14";
+  version = "0.4.15";
 
   src = fetchFromGitHub {
     owner = "bcpearce";
     repo = "homeassistant-gtfs-realtime";
     tag = version;
-    hash = "sha256-tVgMTLnkOeeXKskxf8dvCuaBDKZS+L3UNK5L/GvjkEc=";
+    hash = "sha256-uz0UB1BX2eVkNu/dSdKInwtNvKWzE4VDzuxayjU+7co=";
   };
 
   dependencies = [ gtfs-station-stop ];
