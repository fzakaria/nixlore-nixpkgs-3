From: "S" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] broot: Mark as broken
Date: Sun, 12 Jan 2020 08:05:30 +0000
Message-ID: <77545.patch.2dc4169fd86f@nixpkgs.nixlore.dev>
In-Reply-To: <77545@nixpkgs.nixlore.dev>
References: <77545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77545/commits/2dc4169fd86fcb9639c188007dfde45b6c2c0bbb
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes here- https://github.com/Canop/broot/releases/tag/v0.11.7 say earlier versions **must** upgrade
---
 pkgs/tools/misc/broot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
index 63d5ff69e790..4e98a94877ec 100644
--- a/pkgs/tools/misc/broot/default.nix
+++ b/pkgs/tools/misc/broot/default.nix
@@ -19,5 +19,6 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [ magnetophon ];
     license = with licenses; [ mit ];
     platforms = platforms.all;
+    broken = true;
   };
 }
