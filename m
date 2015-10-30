From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] nixos/kde5: install frameworkintegration
Date: Fri, 30 Oct 2015 21:47:37 +0000
Message-ID: <10731.patch.b36c2dd0a076@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/b36c2dd0a07610a51d26cbe1e7bb850d3058b0e5
X-GitHub-Login: ttuegel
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
