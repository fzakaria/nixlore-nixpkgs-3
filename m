From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mention-bot: notify me of Python changes
Date: Sat, 03 Sep 2016 11:22:51 +0000
Message-ID: <18249.patch.46ef9dfcde66@nixpkgs.nixlore.dev>
In-Reply-To: <18249@nixpkgs.nixlore.dev>
References: <18249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18249/commits/46ef9dfcde6603f50592a538aa9193ecffb4a9e3
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .mention-bot | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.mention-bot b/.mention-bot
index 40e57f996606..13511eeeb4c5 100644
--- a/.mention-bot
+++ b/.mention-bot
@@ -2,5 +2,8 @@
   "userBlacklist": [
     "civodul",
     "jhasse"
+  ],
+  "alwaysNotifyForPaths": [
+    { "name": "FRidh", "files": ["pkgs/top-level/python-packages.nix", "pkgs/development/interpreters/python/*", "pkgs/development/python-modules/*" ] }
   ]
 }
