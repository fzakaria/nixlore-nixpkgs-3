From: "Victor Engmark" <victor.engmark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Maintainers: add l0b0
Date: Mon, 23 Sep 2019 10:44:40 +0000
Message-ID: <69288.patch.058ec02b83ca@nixpkgs.nixlore.dev>
In-Reply-To: <69288@nixpkgs.nixlore.dev>
References: <69288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69288/commits/058ec02b83ca697ed92d1e829dbed1f9e079ad85
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3cb0cd3fa99d..24a4619405ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3674,6 +3674,16 @@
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
