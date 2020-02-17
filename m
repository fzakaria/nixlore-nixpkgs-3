From: "Ersin Akinci" <me@ersinakinci.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] slack: 4.2.0 -> 4.3.3
Date: Mon, 17 Feb 2020 21:42:30 +0000
Message-ID: <80377.patch.1170594e9935@nixpkgs.nixlore.dev>
In-Reply-To: <80377@nixpkgs.nixlore.dev>
References: <80377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80377/commits/1170594e99350f9750ba36e986344ab6ded7f1e3
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/slack/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
index 32f50b6fd638..8037f68c8d11 100644
--- a/pkgs/applications/networking/instant-messengers/slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack/default.nix
@@ -6,7 +6,7 @@ at-spi2-atk, at-spi2-core, libuuid, nodePackages, libpulseaudio, xdg_utils
 
 let
 
-  version = "4.2.0";
+  version = "4.3.3";
 
   inherit (stdenv.hostPlatform) system;
 
