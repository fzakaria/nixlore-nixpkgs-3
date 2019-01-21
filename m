From: "ivegotasthma" <ivegotasthma@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maintainers-list: add myself to maintainers
Date: Mon, 21 Jan 2019 11:06:31 +0000
Message-ID: <54413.patch.90f4df8a4da8@nixpkgs.nixlore.dev>
In-Reply-To: <54413@nixpkgs.nixlore.dev>
References: <54413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54413/commits/90f4df8a4da80ac92fc25525bc468dedf86e946d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2da8781cfa60..7bd75b8082a9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1943,6 +1943,15 @@
     email = "tkatchev@gmail.com";
     name = "Ivan Tkatchev";
   };
+  ivegotasthma = {
+    email = "ivegotasthma@protonmail.com";
+    github = "ivegotasthma";
+    name = "John Doe";
+    keys = [{
+      longkeyid = "rsa4096/09AC52AEA87817A4";
+      fingerprint = "4008 2A5B 56A4 79B9 83CB  95FD 09AC 52AE A878 17A4";
+    }];
+  };
   ixmatus = {
     email = "parnell@digitalmentat.com";
     github = "ixmatus";
