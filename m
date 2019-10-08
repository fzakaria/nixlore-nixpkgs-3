From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5.kscreen: unmark as broken
Date: Tue, 08 Oct 2019 05:25:50 +0000
Message-ID: <70714.patch.e79514ea1aa7@nixpkgs.nixlore.dev>
In-Reply-To: <70714@nixpkgs.nixlore.dev>
References: <70714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70714/commits/e79514ea1aa7d9b0e569419508c64dc0b78dcb78
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/kscreen.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/plasma-5/kscreen.nix b/pkgs/desktops/plasma-5/kscreen.nix
index 4ef6eaf4bded..422bb95c6059 100644
--- a/pkgs/desktops/plasma-5/kscreen.nix
+++ b/pkgs/desktops/plasma-5/kscreen.nix
@@ -14,5 +14,4 @@ mkDerivation {
     libkscreen qtdeclarative qtgraphicaleffects kwindowsystem kdeclarative
     plasma-framework
   ];
-  meta.broken = true;
 }
