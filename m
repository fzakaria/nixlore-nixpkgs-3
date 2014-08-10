From: "Daniel Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add .DS_Store to gitignore so we Mac users don't accidentally pollute nixpkgs with ugliness
Date: Sun, 10 Aug 2014 00:55:51 +0000
Message-ID: <3510.patch.a1d4f7cdd543@nixpkgs.nixlore.dev>
In-Reply-To: <3510@nixpkgs.nixlore.dev>
References: <3510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3510/commits/a1d4f7cdd54325cac5a846614aaf0de7e94e69c7
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.gitignore b/.gitignore
index d43399383a09..16aaf68b70b3 100644
--- a/.gitignore
+++ b/.gitignore
@@ -9,3 +9,5 @@ result-*
 /doc/manual.html
 /doc/manual.pdf
 .version-suffix
+
+.DS_Store
\ No newline at end of file
