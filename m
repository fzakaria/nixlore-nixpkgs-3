From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] libpng2: link to license, SPDX seems geared to old version
Date: Sun, 10 Feb 2019 13:01:09 +0000
Message-ID: <55516.patch.d37b48d1e4b7@nixpkgs.nixlore.dev>
In-Reply-To: <55516@nixpkgs.nixlore.dev>
References: <55516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55516/commits/d37b48d1e4b77aafcfcaad1139690ea4a19944ab
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/51447 for some discussion.
---
 lib/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 58c1b6ee6116..b022d8bc11bf 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -453,7 +453,7 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
 
   libpng2 = {
     fullName = "libpng License v2"; # 1.6.36+
-    inherit (libpng) url;
+    url = "http://www.libpng.org/pub/png/src/libpng-LICENSE.txt";
   };
 
   libtiff = spdx {
