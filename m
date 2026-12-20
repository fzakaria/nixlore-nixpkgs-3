From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.waste_collection_schedule: 2.36.0 -> 2.37.2
Date: Sun, 20 Dec 2026 00:12:01 +0000
Message-ID: <604861.patch.074c7c7cfd3a@nixpkgs.nixlore.dev>
In-Reply-To: <604861@nixpkgs.nixlore.dev>
References: <604861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604861/commits/074c7c7cfd3a5391749690152a37d4a5f1991bc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220001201.9rNTSnjUjTNw_NSAkqiPJIpd0TIxoIIBgkXkARrJraE@z>

---
 .../custom-components/waste_collection_schedule/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
index b3db21acf9ba..ad068b77ba2b 100644
--- a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
@@ -20,13 +20,13 @@
 buildHomeAssistantComponent rec {
   owner = "mampfes";
   domain = "waste_collection_schedule";
-  version = "2.36.0";
+  version = "2.37.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hacs_waste_collection_schedule";
     tag = "v${version}";
-    hash = "sha256-uCWvglnDeJ4/QE1+gnLqM4i6tb5XVb7aQDQC3xOZjfg=";
+    hash = "sha256-cYUmF19K0KiwFiGfru2TwAaLrhCSvad1PrZgntKvfJI=";
   };
 
   dependencies = [
