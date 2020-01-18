From: "Trolli Schmittlauch" <t.schmittlauch+nixos@orlives.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] michabo: mark as broken as it's abandoned by upstream
Date: Sat, 18 Jan 2020 21:01:29 +0000
Message-ID: <77992.patch.3dee41b7e602@nixpkgs.nixlore.dev>
In-Reply-To: <77992@nixpkgs.nixlore.dev>
References: <77992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77992/commits/3dee41b7e6029d1ab0b052c1d5ce9b30bdff97fa
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/michabo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/michabo/default.nix b/pkgs/applications/misc/michabo/default.nix
index 015a326fdc9b..f17de3ae4bfe 100644
--- a/pkgs/applications/misc/michabo/default.nix
+++ b/pkgs/applications/misc/michabo/default.nix
@@ -48,6 +48,7 @@ in mkDerivation rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ fgaz ];
     platforms = platforms.all;
+    broken = true; # has been abandoned upstream: https://socially.whimsic.al/objects/56db0963-ca22-4bf0-be50-88f7e4d4c7ed
   };
 }
 
