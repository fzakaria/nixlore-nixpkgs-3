From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.visualizer: add license
Date: Wed, 23 Dec 2026 00:11:08 +0000
Message-ID: <606216.patch.6b9be25d6aaa@nixpkgs.nixlore.dev>
In-Reply-To: <606216@nixpkgs.nixlore.dev>
References: <606216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606216/commits/6b9be25d6aaae552075333580c01a8f920e8223a
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/visualizer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mp/mpv/scripts/visualizer.nix b/pkgs/by-name/mp/mpv/scripts/visualizer.nix
index a98fac130d0a..7d9cc597031b 100644
--- a/pkgs/by-name/mp/mpv/scripts/visualizer.nix
+++ b/pkgs/by-name/mp/mpv/scripts/visualizer.nix
@@ -20,5 +20,6 @@ buildLua {
     description = "Various audio visualization";
     homepage = "https://github.com/mfcc64/mpv-scripts";
     maintainers = with lib.maintainers; [ kmein ];
+    license = lib.licenses.unlicense;
   };
 }
