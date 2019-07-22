From: =?utf-8?b?yJh0ZWZhbiBELiBNaWjEg2lsxIM=?= <stefan.mihaila@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add cypherpunk2140
Date: Mon, 22 Jul 2019 12:40:09 +0000
Message-ID: <65263.patch.594c287e45ce@nixpkgs.nixlore.dev>
In-Reply-To: <65263@nixpkgs.nixlore.dev>
References: <65263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65263/commits/594c287e45ce812696cc8c5b82eb8fd61758642f
X-GitHub-Login: stefan-mihaila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 339524f703d1..3ab9476f64f8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1148,6 +1148,19 @@
     github = "cwoac";
     name = "Oliver Matthews";
   };
+  cypherpunk2140 = {
+    email = "stefan.mihaila@pm.me";
+    github = "cypherpunk2140";
+    name = "Ștefan D. Mihăilă";
+    keys = [
+      { longkeyid = "rsa4096/6E68A39BF16A3ECB";
+        fingerprint = "CBC9 C7CC 51F0 4A61 3901 C723 6E68 A39B F16A 3ECB";
+      }
+      { longkeyid = "rsa4096/6220AD7846220A52";
+        fingerprint = "7EAB 1447 5BBA 7DDE 7092 7276 6220 AD78 4622 0A52";
+      }
+    ];
+  };
   dalance = {
     email = "dalance@gmail.com";
     github = "dalance";
