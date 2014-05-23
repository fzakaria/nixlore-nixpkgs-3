From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix mistake
Date: Fri, 23 May 2014 10:58:58 +0000
Message-ID: <2727.patch.dc8625305a50@nixpkgs.nixlore.dev>
In-Reply-To: <2727@nixpkgs.nixlore.dev>
References: <2727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2727/commits/dc8625305a503af5af9a486415efee14a7d502fe
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/alsa.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 7699b3bff3e7..d49c2676f7df 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -9,7 +9,7 @@ let
 
   soundState = "/var/lib/alsa/asound.state";
 
-  configPaht = "asound.conf";
+  configPath = "asound.conf";
 
 in
 
