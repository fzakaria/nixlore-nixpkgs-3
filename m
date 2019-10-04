From: "Guillaume Pagnoux" <gpagnoux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add Yumasi
Date: Fri, 04 Oct 2019 14:41:39 +0000
Message-ID: <70403.patch.e2c8c1aa1e98@nixpkgs.nixlore.dev>
In-Reply-To: <70403@nixpkgs.nixlore.dev>
References: <70403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70403/commits/e2c8c1aa1e988d0521f5d16c2dfbea05daf279cc
X-GitHub-Login: Yumasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Guillaume Pagnoux <gpagnoux@gmail.com>
---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 02ebefa1a0fa..a47d43030122 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7152,6 +7152,16 @@
     githubId = 1866448;
     name = "Eric Bailey";
   };
+  Yumasi = {
+    email = "gpagnoux@gmail.com";
+    github = "Yumasi";
+    githubId = 24368641;
+    name = "Guillaume Pagnoux";
+    keys = [{
+      longkeyid = "rsa4096/0xEC5065899AEAAF4C";
+      fingerprint = "85F8 E850 F8F2 F823 F934  535B EC50 6589 9AEA AF4C";
+    }];
+  };
   yvt = {
     email = "i@yvt.jp";
     github = "yvt";
