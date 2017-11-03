From: "Frank Doepper" <woffs@woffs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] licenses.ffsl: non-free
Date: Fri, 03 Nov 2017 22:05:46 +0000
Message-ID: <31210.patch.9bda3f2943b8@nixpkgs.nixlore.dev>
In-Reply-To: <31210@nixpkgs.nixlore.dev>
References: <31210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31210/commits/9bda3f2943b8fb6823c5edeee78328d42072bfbf
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FFSL forbids commercial redistribution
---
 lib/licenses.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 1bb153ce4c31..cbd737dc57f1 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -219,6 +219,7 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
   ffsl = {
     fullName = "Floodgap Free Software License";
     url = http://www.floodgap.com/software/ffsl/license.html;
+    free = false;
   };
 
   free = {
