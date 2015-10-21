From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] nixos/kde5: install frameworkintegration
Date: Wed, 21 Oct 2015 14:31:14 +0000
Message-ID: <10514.patch.0100c72ed7d9@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/0100c72ed7d969a86bebbdf5567f6a5b8e1f6bf1
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/kde5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/kde5.nix b/nixos/modules/services/x11/desktop-managers/kde5.nix
index 4f72d0f47cd9..00859885e087 100644
--- a/nixos/modules/services/x11/desktop-managers/kde5.nix
+++ b/nixos/modules/services/x11/desktop-managers/kde5.nix
@@ -72,6 +72,7 @@ in
       [
         pkgs.qt4 # qtconfig is the only way to set Qt 4 theme
 
+        kf5.frameworkintegration
         kf5.kinit
 
         plasma5.breeze
