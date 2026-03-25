From: "Sergey Silaev" <hello@8am.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] maintainers: add sesav
Date: Wed, 25 Mar 2026 11:51:10 +0000
Message-ID: <503348.patch.6ad9dfcea841@nixpkgs.nixlore.dev>
In-Reply-To: <503348@nixpkgs.nixlore.dev>
References: <503348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503348/commits/6ad9dfcea841b362127220c884e8f5eb43f96f60
X-GitHub-Login: sesav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260325115110.5Tz8_s2_2Wfq4CBFo4aOEaHDG9SucUw1ABOuGnX6ST0@z>

Assisted-by: OpenCode (OpenAI GPT-6.1 Sol)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c6c42febab04..e95fff67881c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27262,6 +27262,12 @@
     name = "Serval";
     keys = [ { fingerprint = "A317 37B3 693C 921B 480C  C629 4A2A AAA3 82F8 294C"; } ];
   };
+  sesav = {
+    email = "hello@8am.dev";
+    github = "sesav";
+    githubId = 1636488;
+    name = "Sergey Silaev";
+  };
   sestrella = {
     email = "sestrella.me@gmail.com";
     github = "sestrella";
