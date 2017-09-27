From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Mark services.firefox.syncserver.{user,group} as removed
Date: Wed, 27 Sep 2017 18:10:22 +0000
Message-ID: <29869.patch.9f5d77964138@nixpkgs.nixlore.dev>
In-Reply-To: <29869@nixpkgs.nixlore.dev>
References: <29869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29869/commits/9f5d779641389e135fda838e5559eca09edd4cff
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/rename.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index eb10d4f428be..473a832c6500 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -198,6 +198,8 @@ with lib;
       "See the 16.09 release notes for more information.")
     (mkRemovedOptionModule [ "services" "phpfpm" "phpIni" ] "")
     (mkRemovedOptionModule [ "services" "dovecot2" "package" ] "")
+    (mkRemovedOptionModule [ "services" "firefox" "syncserver" "user" ] "")
+    (mkRemovedOptionModule [ "services" "firefox" "syncserver" "group" ] "")
     (mkRemovedOptionModule [ "fonts" "fontconfig" "hinting" "style" ] "")
     (mkRemovedOptionModule [ "services" "xserver" "displayManager" "sddm" "themes" ]
       "Set the option `services.xserver.displayManager.sddm.package' instead.")
