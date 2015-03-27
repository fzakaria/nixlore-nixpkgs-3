From: "Remy Goldschmidt" <taktoa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added Eiffel Forum License v1 and v2 to lib/licenses.nix
Date: Fri, 27 Mar 2015 02:29:33 +0000
Message-ID: <7021.patch.1697b2a2281b@nixpkgs.nixlore.dev>
In-Reply-To: <7021@nixpkgs.nixlore.dev>
References: <7021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7021/commits/1697b2a2281b248fa9e053713e18b896b9b9bb5a
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 9b3acf8653b6..09c5fb21606d 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -125,6 +125,16 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "Common Public License 1.0";
   };
 
+  efl10 = spdx {
+    spdxId = "EFL-1.0";
+    fullName = "Eiffel Forum License v1.0";
+  };
+
+  efl20 = spdx {
+    spdxId = "EFL-2.0";
+    fullName = "Eiffel Forum License v2.0";
+  };
+
   epl10 = spdx {
     spdxId = "EPL-1.0";
     fullName = "Eclipse Public License 1.0";
