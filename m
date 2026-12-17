From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/dwl: add maintainer evanwporter
Date: Thu, 17 Dec 2026 03:10:37 +0000
Message-ID: <603494.patch.e9956604043a@nixpkgs.nixlore.dev>
In-Reply-To: <603494@nixpkgs.nixlore.dev>
References: <603494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603494/commits/e9956604043a1475f99b0fd885ec31e7fd648c82
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217031037.fglSLunTY_4cSq8YRmEkIaeqSS0MflpqM3BJv7Vgo8Q@z>

---
 nixos/modules/programs/wayland/dwl.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
index ff01de22fc4b..ebee7ad19772 100644
--- a/nixos/modules/programs/wayland/dwl.nix
+++ b/nixos/modules/programs/wayland/dwl.nix
@@ -105,5 +105,8 @@ in
     ]
   );
 
-  meta.maintainers = with lib.maintainers; [ gurjaka ];
+  meta.maintainers = with lib.maintainers; [
+    gurjaka
+    evanwporter
+  ];
 }
