From: "Rustem B" <bakirov.com@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-canary: 0.0.85 -> 0.0.91
Date: Tue, 06 Aug 2019 15:42:11 +0000
Message-ID: <66213.patch.1b0bc04cc237@nixpkgs.nixlore.dev>
In-Reply-To: <66213@nixpkgs.nixlore.dev>
References: <66213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66213/commits/1b0bc04cc237172a5cd4b043b25d6474f26ddfb3
X-GitHub-Login: RustemB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index c9dfc79d2672..229411a55f11 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -27,10 +27,10 @@ in {
     pname = "discord-canary";
     binaryName = "DiscordCanary";
     desktopName = "Discord Canary";
-    version = "0.0.85";
+    version = "0.0.91";
     src = fetchurl {
-      url = "https://dl-canary.discordapp.net/apps/linux/0.0.85/discord-canary-0.0.85.tar.gz";
-      sha256 = "0kr2mxpghqbj856l09fgw3cmlbdv9h2cd5gxwaymnnywif7czp4j";
+      url = "https://dl-canary.discordapp.net/apps/linux/0.0.91/discord-canary-0.0.91.tar.gz";
+      sha256 = "c85f98413a0db8f3bc2d062f7bac4c8dcbee50c372afae33fe3989593ea9856b";
     };
   };
 }.${branch}
