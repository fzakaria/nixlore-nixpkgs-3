From: "Filip Brcic" <brcha@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add brcha
Date: Sat, 15 Feb 2020 20:40:31 +0000
Message-ID: <80202.patch.df171aa04df3@nixpkgs.nixlore.dev>
In-Reply-To: <80202@nixpkgs.nixlore.dev>
References: <80202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80202/commits/df171aa04df385ba1b046c3b30c8a4b21a5c23ad
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d1f6ee211dc4..d054c1e456e6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1061,6 +1061,16 @@
     githubId = 2506621;
     name = "Brayden Willenborg";
   };
+  brcha = {
+    email = "brcha@yandex.com";
+    github = "brcha";
+    githubId = 37037;
+    name = "Filip Brcic";
+    keys = [{
+      longkeyid = "rsa2048/0x0123456789ABCDEF";
+      fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
+    }];
+  };
   brian-dawn = {
     email = "brian.t.dawn@gmail.com";
     github = "brian-dawn";
