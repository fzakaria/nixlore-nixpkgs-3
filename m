From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] burp: remove unnecessary CHANGELOG entry in burp
Date: Tue, 03 Nov 2015 20:51:22 +0000
Message-ID: <10812.patch.97e659575260@nixpkgs.nixlore.dev>
In-Reply-To: <10812@nixpkgs.nixlore.dev>
References: <10812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10812/commits/97e65957526029bcd6e3c949508dbb4152ae2dc5
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/burp/burp_1.3.48.patch | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/tools/backup/burp/burp_1.3.48.patch b/pkgs/tools/backup/burp/burp_1.3.48.patch
index 4349a861a9a1..fe57202bc34a 100644
--- a/pkgs/tools/backup/burp/burp_1.3.48.patch
+++ b/pkgs/tools/backup/burp/burp_1.3.48.patch
@@ -1,13 +1,3 @@
-diff -Naur burp~/CHANGELOG burp/CHANGELOG
---- burp~/CHANGELOG	2015-11-01 21:14:52.621376413 +0000
-+++ burp/CHANGELOG	2015-11-01 21:31:44.718110435 +0000
-@@ -1,3 +1,6 @@
-+2015-11-01 NixOS Patch:
-+  * remove dependency on /var and use localstatedir instead
-+
- 2014-01-27 Changes in burp-1.3.48:
-   * Bug fix for restoring correct file times on Windows clients.
- 
 diff -Naur burp~/Makefile.in burp/Makefile.in
 --- burp~/Makefile.in	2015-11-01 21:14:52.621376413 +0000
 +++ burp/Makefile.in	2015-11-01 22:09:25.098997115 +0000
