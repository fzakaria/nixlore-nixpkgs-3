From: "Daniel Goertzen" <daniel.goertzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove i386-linux since linux not supported on that cpu
Date: Fri, 21 Dec 2018 16:56:45 +0000
Message-ID: <52634.patch.d129641594e7@nixpkgs.nixlore.dev>
In-Reply-To: <52634@nixpkgs.nixlore.dev>
References: <52634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52634/commits/d129641594e78821422468df1dc2fef45c04eeb3
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 09a0fa57b92d..03bfce256103 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -467,7 +467,6 @@ rec {
   };
 
   selectBySystem = system: {
-      "i386-linux" = pc32;
       "i486-linux" = pc32;
       "i586-linux" = pc32;
       "i686-linux" = pc32;
