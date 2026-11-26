From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] home-assistant-custom-components.arpscan_tracker: 2.2.2 -> 2.3.0
Date: Thu, 26 Nov 2026 14:40:51 +0000
Message-ID: <593662.patch.0ce4777885cd@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/0ce4777885cd9ba5bb32b7c899389d15a00685eb
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144051.EhjEuTArRf5CFsJoXxjgjvNJpmDsT5AjYKGGWsBguMQ@z>

---
 .../custom-components/arpscan_tracker/package.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix b/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
index f9b3e9938f8f..d23101e5134d 100644
--- a/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "cyberjunky";
   domain = "arpscan_tracker";
-  version = "2.2.2";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-arpscan_tracker";
     tag = version;
-    hash = "sha256-IzjqyW5hsbOwJvPykQw7lTbUucQZBY7c1LGkvpz3PQo=";
+    hash = "sha256-m/fJFLUwiVjj/jiPKozxTyDhzP+PB/wGuC2RVEfEl8w=";
   };
 
   dependencies = [
