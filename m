From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix a typo in doc/languages-frameworks/python.section.md.
Date: Mon, 11 Jun 2018 08:55:45 +0000
Message-ID: <41824.patch.98e9dd4ff7c6@nixpkgs.nixlore.dev>
In-Reply-To: <41824@nixpkgs.nixlore.dev>
References: <41824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41824/commits/98e9dd4ff7c6a263b518a65135b6997352d0a584
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 7a48bbaeeeec..d291b44c309c 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -973,7 +973,7 @@ stdenv.mkDerivation {
     # the following packages are related to the dependencies of your python
     # project.
     # In this particular example the python modules listed in the
-    # requirements.tx require the following packages to be installed locally
+    # requirements.txt require the following packages to be installed locally
     # in order to compile any binary extensions they may require.
     #
     taglib
