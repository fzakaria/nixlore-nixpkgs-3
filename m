From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] licenses.nasa13: mark as free
Date: Fri, 21 Dec 2018 15:10:22 +0000
Message-ID: <52629.patch.a7715c03462b@nixpkgs.nixlore.dev>
In-Reply-To: <52629@nixpkgs.nixlore.dev>
References: <52629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52629/commits/a7715c03462b25e72f40c386a751431d28c26d88
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 5ef60b510634..c66b2cbfe93c 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -508,7 +508,6 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
   nasa13 = spdx {
     spdxId = "NASA-1.3";
     fullName = "NASA Open Source Agreement 1.3";
-    free = false;
   };
 
   ncsa = spdx {
