From: "thislooksfun" <tlf@thislooks.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/45] lib.types.attrTag: fix typo in docs
Date: Sat, 08 Aug 2026 19:58:49 +0000
Message-ID: <550583.patch.4b3703c7c93b@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/4b3703c7c93bb1bdeb9a17de3f4cdba9d65b092f
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 7bc536e52af7..f70b39dbfcaf 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1550,7 +1550,7 @@ rec {
 
     ```nix
     { lib, ... }:
-    let inherit (lib) type mkOption;
+    let inherit (lib) types mkOption;
     in {
       options.toyRouter.rules = mkOption {
         description = ''
