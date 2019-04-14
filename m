From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptask: accept versions 2.5.0, 2.5.1, 2.5.2
Date: Sun, 14 Apr 2019 18:32:27 +0000
Message-ID: <59505.patch.ddad4c3fbfd2@nixpkgs.nixlore.dev>
In-Reply-To: <59505@nixpkgs.nixlore.dev>
References: <59505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59505/commits/ddad4c3fbfd2fe5a2b53cc898d875ec98cfe49fe
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ptask/tw-version.patch | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/ptask/tw-version.patch b/pkgs/applications/misc/ptask/tw-version.patch
index 995fffeda2f8..81a0f31e1b34 100644
--- a/pkgs/applications/misc/ptask/tw-version.patch
+++ b/pkgs/applications/misc/ptask/tw-version.patch
@@ -1,11 +1,13 @@
 --- a/src/tw.c	2017-02-21 22:56:19.289037608 +0100
 +++ b/src/tw.c	2017-02-21 22:57:04.726814256 +0100
-@@ -116,7 +116,7 @@
+@@ -116,7 +116,9 @@
  	    || !strcmp(ver, "2.3.0")
  	    || !strcmp(ver, "2.4.0")
  	    || !strcmp(ver, "2.4.1")
 -	    || !strcmp(ver, "2.5.0"))
-+	    || !strcmp(ver, "2.5.1"))
++	    || !strcmp(ver, "2.5.0")
++	    || !strcmp(ver, "2.5.1")
++	    || !strcmp(ver, "2.5.2"))
  		return 1;
  	else
  		return 0;
