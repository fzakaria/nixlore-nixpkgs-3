From: "Nikita Voloboev" <nikita.voloboev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] watchexec: fix
Date: Fri, 07 Sep 2018 12:31:46 +0000
Message-ID: <46313.patch.b3a2391c538e@nixpkgs.nixlore.dev>
In-Reply-To: <46313@nixpkgs.nixlore.dev>
References: <46313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46313/commits/b3a2391c538e2f5a0e9212574bfa71594ae61169
X-GitHub-Login: nikivdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/watchexec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/watchexec/default.nix b/pkgs/tools/misc/watchexec/default.nix
index b20432baf0e2..1f4a3060f78d 100644
--- a/pkgs/tools/misc/watchexec/default.nix
+++ b/pkgs/tools/misc/watchexec/default.nix
@@ -25,6 +25,6 @@ buildRustPackage rec {
     homepage = https://github.com/watchexec/watchexec;
     license = with licenses; [ asl20 ];
     maintainers = [ maintainers.michalrus ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
