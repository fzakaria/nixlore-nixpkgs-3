From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/95] gitignore: result-* and make absolute doc ignores
Date: Thu, 26 Jun 2014 01:45:59 +0000
Message-ID: <3085.patch.fa10072c8f8b@nixpkgs.nixlore.dev>
In-Reply-To: <3085@nixpkgs.nixlore.dev>
References: <3085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3085/commits/fa10072c8f8bbcfaae10ed4484bc32330068e204
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/.gitignore b/.gitignore
index 105e621d7021..d43399383a09 100644
--- a/.gitignore
+++ b/.gitignore
@@ -3,8 +3,9 @@
 .*.swp
 .*.swo
 result
-doc/NEWS.html
-doc/NEWS.txt
-doc/manual.html
-doc/manual.pdf
+result-*
+/doc/NEWS.html
+/doc/NEWS.txt
+/doc/manual.html
+/doc/manual.pdf
 .version-suffix
