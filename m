From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <cillian.deroiste@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Move the submitting-changes down, after coding conventions
Date: Sat, 11 Jul 2015 18:00:12 +0000
Message-ID: <8752.patch.8a1a97c35c0d@nixpkgs.nixlore.dev>
In-Reply-To: <8752@nixpkgs.nixlore.dev>
References: <8752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8752/commits/8a1a97c35c0dfbe3db648335961da6550ff63ecd
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/manual.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/manual.xml b/doc/manual.xml
index 801d8eeed62f..1f1f50f75fb6 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -11,7 +11,6 @@
 
   <xi:include href="introduction.xml" />
   <xi:include href="quick-start.xml" />
-  <xi:include href="submitting-changes.xml" />
   <xi:include href="stdenv.xml" />
   <xi:include href="packageconfig.xml" />
   <xi:include href="functions.xml" />
@@ -19,6 +18,7 @@
   <xi:include href="language-support.xml" />
   <xi:include href="package-notes.xml" />
   <xi:include href="coding-conventions.xml" />
+  <xi:include href="submitting-changes.xml" />
   <xi:include href="haskell-users-guide.xml" />
   <xi:include href="contributing.xml" />
 
