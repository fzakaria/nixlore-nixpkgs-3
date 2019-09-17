From: "Adam Saponara" <as@php.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add adsr
Date: Tue, 17 Sep 2019 02:26:42 +0000
Message-ID: <68949.patch.7a2084ee7b26@nixpkgs.nixlore.dev>
In-Reply-To: <68949@nixpkgs.nixlore.dev>
References: <68949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68949/commits/7a2084ee7b260c8282874ec45b6712a3c1b94966
X-GitHub-Login: adsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 058561eb624a..96cd75b014bb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -184,6 +184,12 @@
     githubId = 1250775;
     name = "Adolfo E. García Castro";
   };
+  adsr = {
+    email = "as@php.net";
+    github = "adsr";
+    githubId = 315003;
+    name = "Adam Saponara";
+  };
   aepsil0n = {
     email = "eduard.bopp@aepsil0n.de";
     github = "aepsil0n";
