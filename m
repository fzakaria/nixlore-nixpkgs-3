From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git: ignore doc/functions/library/generated
Date: Sat, 09 Mar 2019 02:24:11 +0000
Message-ID: <57102.patch.4ac49c5e115c@nixpkgs.nixlore.dev>
In-Reply-To: <57102@nixpkgs.nixlore.dev>
References: <57102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57102/commits/4ac49c5e115c1e598d4d526b2a543acd7d38b6e3
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/.gitignore | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/doc/.gitignore b/doc/.gitignore
index cb07135e6858..b5c58be03d15 100644
--- a/doc/.gitignore
+++ b/doc/.gitignore
@@ -1,7 +1,8 @@
 *.chapter.xml
 *.section.xml
 .version
-out
-manual-full.xml
-highlightjs
+functions/library/generated
 functions/library/locations.xml
+highlightjs
+manual-full.xml
+out
