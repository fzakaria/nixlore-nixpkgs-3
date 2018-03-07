From: "pukkamustard" <pukkamustard@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyway: refactor supported platforms
Date: Wed, 07 Mar 2018 16:32:16 +0000
Message-ID: <36432.patch.d51aaa3a9989@nixpkgs.nixlore.dev>
In-Reply-To: <36432@nixpkgs.nixlore.dev>
References: <36432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36432/commits/d51aaa3a998960f4f820e2848712636370ea1667
X-GitHub-Login: pukkamustard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other Unix platforms are supported (not only Linux).
---
 pkgs/development/tools/flyway/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/flyway/default.nix b/pkgs/development/tools/flyway/default.nix
index 11e2c6d2c5a4..43026e55e7f3 100644
--- a/pkgs/development/tools/flyway/default.nix
+++ b/pkgs/development/tools/flyway/default.nix
@@ -23,7 +23,7 @@
         description = "Evolve your Database Schema easily and reliably across all your instances";
         homepage = "https://flywaydb.org/";
         license = licenses.asl20;
-        platforms = platforms.linux;
+        platforms = platforms.unix;
         maintainers = [ maintainers.cmcdragonkai ];
       };
     }
