From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.custom_icons: 1.0.2 -> 1.1.1
Date: Wed, 16 Dec 2026 06:32:01 +0000
Message-ID: <603080.patch.d021004bdb80@nixpkgs.nixlore.dev>
In-Reply-To: <603080@nixpkgs.nixlore.dev>
References: <603080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603080/commits/d021004bdb806470f49839a49b2115456b605b3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/custom_icons/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/custom_icons/package.nix b/pkgs/servers/home-assistant/custom-components/custom_icons/package.nix
index 9b4bef2b9c63..d819ff0477c6 100644
--- a/pkgs/servers/home-assistant/custom-components/custom_icons/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/custom_icons/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "thomasloven";
   domain = "custom_icons";
-  version = "1.0.2";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "hass-custom_icons";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RJ9lfEFzKIFacOkOBlpS+7YJjHFxxRNmOQtIxt0Z8ks=";
+    hash = "sha256-xmpdwsSZO/3hFyQxZyE/JMWOZLkc+Ojs0NJ05HEWVBI=";
   };
 
   meta = {
