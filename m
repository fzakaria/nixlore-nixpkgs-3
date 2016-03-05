From: "Jan Niklas Hasse" <jhasse@bixense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Blacklist jhasse
Date: Sat, 05 Mar 2016 22:24:32 +0000
Message-ID: <13697.patch.872f5d049ceb@nixpkgs.nixlore.dev>
In-Reply-To: <13697@nixpkgs.nixlore.dev>
References: <13697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13697/commits/872f5d049cebee0f4536ca18d90b77fd8e233fbf
X-GitHub-Login: jhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .mention-bot | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.mention-bot b/.mention-bot
index 4c200e30279a..40e57f996606 100644
--- a/.mention-bot
+++ b/.mention-bot
@@ -1,5 +1,6 @@
 {
   "userBlacklist": [
-    "civodul"
+    "civodul",
+    "jhasse"
   ]
 }
