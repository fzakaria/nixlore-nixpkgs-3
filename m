From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mention-bot: blacklist all-packages.nix
Date: Sat, 03 Sep 2016 11:22:52 +0000
Message-ID: <18249.patch.a39bc6e44213@nixpkgs.nixlore.dev>
In-Reply-To: <18249@nixpkgs.nixlore.dev>
References: <18249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18249/commits/a39bc6e44213929f08d6f734862e135a4110ca3a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .mention-bot | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.mention-bot b/.mention-bot
index 13511eeeb4c5..64f0ed854c49 100644
--- a/.mention-bot
+++ b/.mention-bot
@@ -5,5 +5,6 @@
   ],
   "alwaysNotifyForPaths": [
     { "name": "FRidh", "files": ["pkgs/top-level/python-packages.nix", "pkgs/development/interpreters/python/*", "pkgs/development/python-modules/*" ] }
-  ]
+  ],
+  "fileBlacklist": ["pkgs/top-level/all-packages.nix"]
 }
