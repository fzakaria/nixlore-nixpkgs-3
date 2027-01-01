From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.tibber_local: 2026.12.7 -> 2027.1.0
Date: Fri, 01 Jan 2027 23:25:11 +0000
Message-ID: <610353.patch.3e10a8163852@nixpkgs.nixlore.dev>
In-Reply-To: <610353@nixpkgs.nixlore.dev>
References: <610353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610353/commits/3e10a816385216f63201769dc619d5b48442692b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/tibber_local/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
index c4dfe5540e19..7862f0fc74b4 100644
--- a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "marq24";
   domain = "tibber_local";
-  version = "2026.12.7";
+  version = "2027.1.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-tibber-pulse-local";
     tag = version;
-    hash = "sha256-rEjM4p2wpmZCN1re3CyfHu2rPdvVCMON96dxUyLnsvY=";
+    hash = "sha256-xMneBZvkgK1zOosxP1xBncZ/hckdfsBBYs85WRwoqgU=";
   };
 
   dependencies = [
