From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] mention-bot: blacklist civodul, fixes #11488
Date: Thu, 10 Dec 2015 20:50:44 +0000
Message-ID: <11614.patch.c51227897653@nixpkgs.nixlore.dev>
In-Reply-To: <11614@nixpkgs.nixlore.dev>
References: <11614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11614/commits/c51227897653009074306ac470099d7dd6ed3dd0
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .mention-bot | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 .mention-bot

diff --git a/.mention-bot b/.mention-bot
new file mode 100644
index 000000000000..36e38ed82b9d
--- /dev/null
+++ b/.mention-bot
@@ -0,0 +1,6 @@
+{
+  // users in this list will never be mentioned by mention-bot
+  "userBlacklist": [
+    "civodul"
+  ]
+}
