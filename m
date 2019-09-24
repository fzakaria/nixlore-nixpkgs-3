From: "Victor Engmark" <victor.engmark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Maintainers: add l0b0
Date: Tue, 24 Sep 2019 08:58:35 +0000
Message-ID: <69341.patch.46285a8efdad@nixpkgs.nixlore.dev>
In-Reply-To: <69341@nixpkgs.nixlore.dev>
References: <69341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69341/commits/46285a8efdad5d8fcbf608bd42e19d31654cc251
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7a27263275a8..d01bb9487bd3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3754,6 +3754,16 @@
     githubId = 689294;
     name = "Daiderd Jordan";
   };
+  l0b0 = {
+    email = "victor.engmark@gmail.com";
+    github = "l0b0";
+    # gitlab = "victor-engmark";
+    name = "Victor Engmark";
+    keys = [{
+      longkeyid = "rsa4096/0xEC92D395260D3194";
+      fingerprint = "E5D2 3A00 D8C6 93B4 C2AC  D93C EC92 D395 260D 3194";
+    }];
+  };
   lo1tuma = {
     email = "schreck.mathias@gmail.com";
     github = "lo1tuma";
