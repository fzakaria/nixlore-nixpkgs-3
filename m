From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] nixos/geoclue2: whitelist Phosh by default
Date: Mon, 14 Dec 2026 21:29:10 +0000
Message-ID: <602501.patch.38371896eeac@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/38371896eeac5cea73315af02f94ca1d204a6509
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212910.GSMuYjhkrQBFd_6J7JUjR4Q0SKWPTxNAJocpvSTuZ4s@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 nixos/modules/services/desktops/geoclue2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index e44816cf2542..bb0a5ebefb89 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -85,6 +85,7 @@ in
         default = [
           "gnome-shell"
           "io.elementary.desktop.agent-geoclue2"
+          "sm.puri.Phosh"
         ];
         description = ''
           Desktop IDs (without the .desktop extension) of whitelisted agents.
