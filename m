From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.plant: 2026.12.0 -> 2026.12.2
Date: Tue, 15 Dec 2026 15:53:42 +0000
Message-ID: <602824.patch.215ea5368d79@nixpkgs.nixlore.dev>
In-Reply-To: <602824@nixpkgs.nixlore.dev>
References: <602824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602824/commits/215ea5368d79268bbac1fc866e95ce1bc98c69b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/plant/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/plant/package.nix b/pkgs/servers/home-assistant/custom-components/plant/package.nix
index cddd0257d347..d17252692b6e 100644
--- a/pkgs/servers/home-assistant/custom-components/plant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/plant/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "olen";
   domain = "plant";
-  version = "2026.12.0";
+  version = "2026.12.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "homeassistant-plant";
     tag = "v${version}";
-    hash = "sha256-nx926/6fbVfz1wuKygfGPsabfuDIufNi/xY/VMynkw8=";
+    hash = "sha256-yAoF039aV6gkWpXeDTKhHRR+6yFjgW78+LgAYeEINqk=";
   };
 
   dependencies = [
