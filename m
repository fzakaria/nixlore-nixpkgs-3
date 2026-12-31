From: "thislooksfun" <tlf@thislooks.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] lib.types.attrTag: fix typo in docs
Date: Thu, 31 Dec 2026 19:51:11 +0000
Message-ID: <609932.patch.655043749f78@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/655043749f78a0650da66c63c26f42a4b106ac6f
X-GitHub-Login: bratfizyk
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
