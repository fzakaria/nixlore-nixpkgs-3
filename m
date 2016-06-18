From: "Francis St-Amour" <m_psyco2@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stumpwm: Fixed v0.9.9's sha256
Date: Sat, 18 Jun 2016 14:05:50 +0000
Message-ID: <16310.patch.13576bdc68ce@nixpkgs.nixlore.dev>
In-Reply-To: <16310@nixpkgs.nixlore.dev>
References: <16310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16310/commits/13576bdc68ce646362d01789e42df47c5504ef44
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/stumpwm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/stumpwm/default.nix b/pkgs/applications/window-managers/stumpwm/default.nix
index e68e90b801d2..91ee7dedb5db 100644
--- a/pkgs/applications/window-managers/stumpwm/default.nix
+++ b/pkgs/applications/window-managers/stumpwm/default.nix
@@ -13,7 +13,7 @@ let
     "latest" = {
       name = "0.9.9";
       rev = "refs/tags/0.9.9";
-      sha256 = "05fkng2wlmhy3kb9zhrrv9zpa16g2p91p5y0wvmwkppy04cw04ps";
+      sha256 = "0hmvbdk2yr5wrkiwn9dfzf65s4xc2qifj0sn6w2mghzp96cph79k";
       patches = [ ./fix-module-path.patch ];
     };
     "git" = {
