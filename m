From: "Freeman Latif" <freeman.latif@smarkets.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androidenv: add emulator v29.3.6
Date: Mon, 27 Jan 2020 18:53:49 +0000
Message-ID: <78623.patch.7bf582265385@nixpkgs.nixlore.dev>
In-Reply-To: <78623@nixpkgs.nixlore.dev>
References: <78623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78623/commits/7bf582265385960f5eca33556586a78d2f33c750
X-GitHub-Login: fmnxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/androidenv/generated/packages.nix  | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/generated/packages.nix b/pkgs/development/mobile/androidenv/generated/packages.nix
index db1f7f1b8d32..53a13fff7605 100644
--- a/pkgs/development/mobile/androidenv/generated/packages.nix
+++ b/pkgs/development/mobile/androidenv/generated/packages.nix
@@ -1012,6 +1012,32 @@
       
     };
   };
+
+  "emulator"."29.3.6".macosx = {
+    name = "emulator";
+    path = "emulator";
+    revision = "29.3.6";
+    displayName = "Android Emulator";
+    archives = {
+      macosx = fetchurl {
+        url = https://dl.google.com/android/repository/emulator-darwin-6137948.zip;
+        sha1 = "cc6388d71b1266dc366a972abea7a9d98ee34d33";
+      };
+    };
+  };
+
+  "emulator"."29.3.6".linux = {
+    name = "emulator";
+    path = "emulator";
+    revision = "29.3.6";
+    displayName = "Android Emulator";
+    archives = {
+      linux = fetchurl {
+        url = https://dl.google.com/android/repository/emulator-linux-6137948.zip;
+        sha1 = "f275185f2d8d627141c03d1ffdcac96d9f4ea035";
+      };
+    };
+  };
   
   "lldb"."2.0.2558144" = {
     
