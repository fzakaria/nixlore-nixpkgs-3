From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] licenses: add stk
Date: Sun, 15 Mar 2020 09:46:05 +0000
Message-ID: <82642.patch.f3301f67894b@nixpkgs.nixlore.dev>
In-Reply-To: <82642@nixpkgs.nixlore.dev>
References: <82642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82642/commits/f3301f67894ba8d3614f4eb839f28a85ebd767d9
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 850de29e7d13..d47deccfec30 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -703,6 +703,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
     free = false;
   };
 
+  stk = {
+    shortName = "stk";
+    fullName = "Synthesis Tool Kit 4.3";
+    url = https://github.com/thestk/stk/blob/master/LICENSE;
+  };
+
   tcltk = spdx {
     spdxId = "TCL";
     fullName = "TCL/TK License";
