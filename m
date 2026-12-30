From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/retroarch: add libretro team
Date: Wed, 30 Dec 2026 07:50:26 +0000
Message-ID: <609328.patch.d4710b045dce@nixpkgs.nixlore.dev>
In-Reply-To: <609328@nixpkgs.nixlore.dev>
References: <609328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609328/commits/d4710b045dce08cb85c73ebcd720aa2218133186
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 nixos/modules/services/x11/desktop-managers/retroarch.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/retroarch.nix b/nixos/modules/services/x11/desktop-managers/retroarch.nix
index 445de823e03f..674e60d4b9ab 100644
--- a/nixos/modules/services/x11/desktop-managers/retroarch.nix
+++ b/nixos/modules/services/x11/desktop-managers/retroarch.nix
@@ -45,4 +45,5 @@ in
   };
 
   meta.maintainers = with maintainers; [ j0hax ];
+  meta.teams = [ teams.libretro ];
 }
