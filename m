From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.openplantbook: 2026.12.0 -> 2026.12.1
Date: Tue, 15 Dec 2026 15:39:15 +0000
Message-ID: <602819.patch.6f6b4b1bcc08@nixpkgs.nixlore.dev>
In-Reply-To: <602819@nixpkgs.nixlore.dev>
References: <602819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602819/commits/6f6b4b1bcc089e4092960201197b803c182ace2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/openplantbook/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix b/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
index a638bf07bdb7..984af14a9c15 100644
--- a/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
@@ -13,13 +13,13 @@
 buildHomeAssistantComponent rec {
   owner = "olen";
   domain = "openplantbook";
-  version = "2026.12.0";
+  version = "2026.12.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-openplantbook";
     tag = "v${version}";
-    hash = "sha256-Aaxb6N8U9YLrPi/BeoHl7G4JyMAucZbUf1sYIKxtsog=";
+    hash = "sha256-BZcXLtnz/cbeUFu0H3J0/JTP0sAzToiaOybtVGlm5xY=";
   };
 
   dependencies = [
