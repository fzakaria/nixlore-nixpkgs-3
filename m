From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zdoom: Fix typo from 1cc9d9ef2ce80dee5c8f2ef9f8ae20ae76337d73
Date: Sun, 18 Dec 2016 09:29:07 +0000
Message-ID: <21254.patch.9f3916c2b6a5@nixpkgs.nixlore.dev>
In-Reply-To: <21254@nixpkgs.nixlore.dev>
References: <21254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21254/commits/9f3916c2b6a5d41605afa65d1e7a0e41e32ea595
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/zdoom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/zdoom/default.nix b/pkgs/games/zdoom/default.nix
index 4aca0e0114dc..a217c7217b6e 100644
--- a/pkgs/games/zdoom/default.nix
+++ b/pkgs/games/zdoom/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     # Doom source license, MAME license
     license = licenses.unfreeRedistributable;
     platforms = platforms.linux;
-    maintainers = with maintainer;s [ lassulus ];
+    maintainers = with maintainers; [ lassulus ];
   };
 }
 
