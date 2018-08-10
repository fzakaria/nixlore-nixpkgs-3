From: "Michael Peyton Jones" <me@michaelpj.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xfce: include comment about desktop-file-utils
Date: Fri, 10 Aug 2018 10:13:59 +0000
Message-ID: <44866.patch.150c759f9fa9@nixpkgs.nixlore.dev>
In-Reply-To: <44866@nixpkgs.nixlore.dev>
References: <44866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44866/commits/150c759f9fa91233ca6e6898a9ac9cef7016af14
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/xfce.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index ae155470419d..a016085af02d 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -59,6 +59,8 @@ in
       tango-icon-theme
       xfce4-icon-theme
 
+      # having these utilities on the path makes the system 
+      # path builder update mime entries
       desktop-file-utils
       shared-mime-info
 
