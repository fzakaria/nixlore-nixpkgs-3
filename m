From: "Serg Nesterov" <i.am.cust0dian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add cust0dian
Date: Wed, 11 Mar 2020 17:26:37 +0000
Message-ID: <82332.patch.23edc036f14b@nixpkgs.nixlore.dev>
In-Reply-To: <82332@nixpkgs.nixlore.dev>
References: <82332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82332/commits/23edc036f14bffa5b81d855d004915776e455de7
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 574619b2b31f..6d2fe92bde6b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1560,6 +1560,16 @@
     githubId = 490965;
     name = "Craig Swank";
   };
+  cust0dian = {
+    name = "Serg Nesterov";
+    email = "i.am.cust0dian@gmail.com";
+    github = "cust0dian";
+    githubId = 389387;
+    keys = [{
+      longkeyid = "rsa4096/0x1512F6EB84AECC8C";
+      fingerprint = "6E7D BA30 DB5D BA60 693C  3BE3 1512 F6EB 84AE CC8C";
+    }];
+  };
   cwoac = {
     email = "oliver@codersoffortune.net";
     github = "cwoac";
