From: "makefu" <makefu@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add Beerware
Date: Mon, 03 Oct 2016 17:51:32 +0000
Message-ID: <19204.patch.46370ee1787f@nixpkgs.nixlore.dev>
In-Reply-To: <19204@nixpkgs.nixlore.dev>
References: <19204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19204/commits/46370ee1787f1f5fb6e55ef542ef1e9f028c3e16
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index a106e0727267..9c93efa5b182 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -65,6 +65,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "Boost Software License 1.0";
   };
 
+  beerware = spdx {
+    spdxId = "Beerware";
+    fullName = ''Beerware License'';
+  };
+
   bsd2 = spdx {
     spdxId = "BSD-2-Clause";
     fullName = ''BSD 2-clause "Simplified" License'';
