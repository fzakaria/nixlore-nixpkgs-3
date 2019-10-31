From: "Lars Gregori" <lars.gregori@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] adjust maintainer list
Date: Thu, 31 Oct 2019 20:29:27 +0000
Message-ID: <72385.patch.8d931fb6b4b3@nixpkgs.nixlore.dev>
In-Reply-To: <72385@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385/commits/8d931fb6b4b3ff56217c28bbad58e9b3b2850040
X-GitHub-Login: choas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5ecb2f78195f..4e76b4d64864 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1194,6 +1194,12 @@
     githubId = 30435868;
     name = "Okina Matara";
   };
+  choas = {
+    email = "github@larsgregori.de";
+    github = "choas";
+    githubId = 138015;
+    name = "Lars Gregori";
+  };
   choochootrain = {
     email = "hurshal@imap.cc";
     github = "choochootrain";
