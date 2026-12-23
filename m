From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] almanah: Reduce maintainer set
Date: Wed, 23 Dec 2026 05:47:09 +0000
Message-ID: <606285.patch.930a2f3f7bb1@nixpkgs.nixlore.dev>
In-Reply-To: <606285@nixpkgs.nixlore.dev>
References: <606285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606285/commits/930a2f3f7bb1b731a4a5d4971c397a8dd6e97b63
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not part of GNOME Core or GNOME Circle:
https://github.com/NixOS/nixpkgs/pull/606285#discussion_r5029961072
---
 pkgs/by-name/al/almanah/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/almanah/package.nix b/pkgs/by-name/al/almanah/package.nix
index 509a2f6a1635..165129eb4239 100644
--- a/pkgs/by-name/al/almanah/package.nix
+++ b/pkgs/by-name/al/almanah/package.nix
@@ -73,6 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.gnome.org/GNOME/almanah";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    teams = [ lib.teams.gnome ];
+    maintainers = with lib.maintainers; [ jtojnar ];
   };
 })
