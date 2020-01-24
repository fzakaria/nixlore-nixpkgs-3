From: "samlich" <1349989+samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maintainers: add samlich
Date: Fri, 24 Jan 2020 20:20:54 +0000
Message-ID: <78437.patch.db6ef4dccfa6@nixpkgs.nixlore.dev>
In-Reply-To: <78437@nixpkgs.nixlore.dev>
References: <78437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78437/commits/db6ef4dccfa6ca05c6bf368137a48f9d6b94b238
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bcfc7007b6b1..acd8bbcde8fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6181,6 +6181,16 @@
     githubId = 6022042;
     name = "Sam Parkinson";
   };
+  samlich = {
+    email = "nixos@samli.ch";
+    github = "samlich";
+    githubId = 1349989;
+    name = "samlich";
+    keys = [{
+      longkeyid = "rsa4096/B1568953B1939F1C";
+      fingerprint = "AE8C 0836 FDF6 3FFC 9580  C588 B156 8953 B193 9F1C";
+    }];
+  };
   samrose = {
    email = "samuel.rose@gmail.com";
    github = "samrose";
