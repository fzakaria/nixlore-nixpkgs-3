From: "isgy" <isgy@teiyg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add isgy
Date: Thu, 07 Nov 2019 11:27:45 +0000
Message-ID: <72974.patch.72e9d05a5c79@nixpkgs.nixlore.dev>
In-Reply-To: <72974@nixpkgs.nixlore.dev>
References: <72974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72974/commits/72e9d05a5c791b0cc4bbfeca007d9d240c021302
X-GitHub-Login: tgys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers: fixed typo
---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5948944aa23f..bd50766fbb07 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2878,6 +2878,15 @@
     githubId = 137306;
     name = "Michele Catalano";
   };
+  isgy = {
+    email = "isgy@teiyg.com";
+    github = "isgy";
+    githubId = 13622947;
+    keys = [{
+      longkeyid = "rsa4096/0xD3E1B013B4631293";
+      fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293";
+    }];
+  };
   ivan = {
     email = "ivan@ludios.org";
     github = "ivan";
