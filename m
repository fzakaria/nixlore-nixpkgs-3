From: "Ersin Akinci" <me@ersinakinci.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slack: 4.3.3 -> 4.2.0
Date: Mon, 17 Feb 2020 21:42:31 +0000
Message-ID: <80377.patch.53864089919a@nixpkgs.nixlore.dev>
In-Reply-To: <80377@nixpkgs.nixlore.dev>
References: <80377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80377/commits/53864089919a44ce5951dbaa1bd42be83d65f35a
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.3.3 not available yet for Linux
---
 .../networking/instant-messengers/slack/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
index 8037f68c8d11..32f50b6fd638 100644
--- a/pkgs/applications/networking/instant-messengers/slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack/default.nix
@@ -6,7 +6,7 @@ at-spi2-atk, at-spi2-core, libuuid, nodePackages, libpulseaudio, xdg_utils
 
 let
 
-  version = "4.3.3";
+  version = "4.2.0";
 
   inherit (stdenv.hostPlatform) system;
 
