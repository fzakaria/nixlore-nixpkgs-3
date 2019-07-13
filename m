From: "MetaDark" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add metadark
Date: Sat, 13 Jul 2019 13:26:51 +0000
Message-ID: <64705.patch.c7b5cfab44ac@nixpkgs.nixlore.dev>
In-Reply-To: <64705@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705/commits/c7b5cfab44ac1915ae81bf329dd272f3e858b722
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5d686a109a48..8a57f3539a67 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3248,6 +3248,11 @@
     email = "softs@metabarcoding.org";
     name = "Celine Mercier";
   };
+  metadark = {
+    email = "kira.bruneau@gmail.com";
+    name = "Kira Bruneau";
+    github = "metadark";
+  };
   mfossen = {
     email = "msfossen@gmail.com";
     github = "mfossen";
