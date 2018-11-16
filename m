From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/licenses: remove bsl10
Date: Fri, 16 Nov 2018 16:58:08 +0000
Message-ID: <50464.patch.4ef0760808b6@nixpkgs.nixlore.dev>
In-Reply-To: <50464@nixpkgs.nixlore.dev>
References: <50464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50464/commits/4ef0760808b64d751f6605ac453b281e5d29ba1f
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Licence isn't used anywhere and nonfree.
---
 lib/licenses.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index ee84ea9d8623..ed91b5adedbf 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -105,12 +105,6 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = ''BSD 4-clause "Original" or "Old" License'';
   };
 
-  bsl10 = {
-    fullName = "Business Source License 1.0";
-    url = https://mariadb.com/bsl10;
-    free = false;
-  };
-
   bsl11 = {
     fullName = "Business Source License 1.1";
     url = https://mariadb.com/bsl11;
