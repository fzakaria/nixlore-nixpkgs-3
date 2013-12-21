From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libjpeg-turbo: Fixed path in patch.
Date: Sat, 21 Dec 2013 04:36:08 +0000
Message-ID: <1399.patch.5dd127683934@nixpkgs.nixlore.dev>
In-Reply-To: <1399@nixpkgs.nixlore.dev>
References: <1399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1399/commits/5dd1276839340e3a0f864b9dccf93bb5a2ca15f7
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libjpeg-turbo-1.3.0-CVE-2013-6629-and-6630.patch          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libjpeg-turbo/libjpeg-turbo-1.3.0-CVE-2013-6629-and-6630.patch b/pkgs/development/libraries/libjpeg-turbo/libjpeg-turbo-1.3.0-CVE-2013-6629-and-6630.patch
index 883ccfb1ed2a..8c0f9c75054a 100644
--- a/pkgs/development/libraries/libjpeg-turbo/libjpeg-turbo-1.3.0-CVE-2013-6629-and-6630.patch
+++ b/pkgs/development/libraries/libjpeg-turbo/libjpeg-turbo-1.3.0-CVE-2013-6629-and-6630.patch
@@ -4,8 +4,8 @@ http://bugzilla.redhat.com/show_bug.cgi?id=1031734
 http://bugzilla.redhat.com/show_bug.cgi?id=1031749
 http://sourceforge.net/p/libjpeg-turbo/code/1090/
 
---- jdmarker.c
-+++ jdmarker.c
+--- libjpeg-turbo-1.3.0/jdmarker.c
++++ libjpeg-turbo-1.3.0/jdmarker.c
 @@ -304,7 +304,7 @@
  /* Process a SOS marker */
  {
