From: =?utf-8?q?Raquel_Garc=C3=ADa_Bautista?= <raquel.garcia.bautista@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix meta typo
Date: Thu, 15 Nov 2018 16:20:45 +0000
Message-ID: <50409.patch.595e3b3bad27@nixpkgs.nixlore.dev>
In-Reply-To: <50409@nixpkgs.nixlore.dev>
References: <50409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50409/commits/595e3b3bad2713a7fd0a5ceb67128d10088aaa0c
X-GitHub-Login: raquelgb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/turtl-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/turtl-server/default.nix b/pkgs/servers/turtl-server/default.nix
index 371d3865da50..e7ef0b1b7df0 100644
--- a/pkgs/servers/turtl-server/default.nix
+++ b/pkgs/servers/turtl-server/default.nix
@@ -62,7 +62,7 @@ in stdenv.mkDerivation {
     description = "Turtl notebook server";
     license = licenses.agpl3;
     homepage = https://github.com/turtl/server;
-    maintainer = [ maintainers.raquelgb maintainers.rafaelgg ];
+    maintainers = [ maintainers.raquelgb maintainers.rafaelgg ];
     platforms = platforms.linux;
   };
 }
