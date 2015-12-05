From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove illegal comment from .mention-bot
Date: Sat, 05 Dec 2015 17:24:43 +0000
Message-ID: <11488.patch.1451b8935f80@nixpkgs.nixlore.dev>
In-Reply-To: <11488@nixpkgs.nixlore.dev>
References: <11488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11488/commits/1451b8935f80ec40cc4b93f8cc6e9155399ba84e
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .mention-bot | 1 -
 1 file changed, 1 deletion(-)

diff --git a/.mention-bot b/.mention-bot
index 36e38ed82b9d..4c200e30279a 100644
--- a/.mention-bot
+++ b/.mention-bot
@@ -1,5 +1,4 @@
 {
-  // users in this list will never be mentioned by mention-bot
   "userBlacklist": [
     "civodul"
   ]
