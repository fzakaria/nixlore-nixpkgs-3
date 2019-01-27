From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixpkgs/manual: add one more fix for a missed review
Date: Sun, 27 Jan 2019 03:36:16 +0000
Message-ID: <54659.patch.a376d624410b@nixpkgs.nixlore.dev>
In-Reply-To: <54659@nixpkgs.nixlore.dev>
References: <54659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54659/commits/a376d624410b91fed47a17b7b4db39278a9ddb6b
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/trivial-builders.xml | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/doc/functions/trivial-builders.xml b/doc/functions/trivial-builders.xml
index c5972d3ea908..92a07aedb5b9 100644
--- a/doc/functions/trivial-builders.xml
+++ b/doc/functions/trivial-builders.xml
@@ -67,9 +67,10 @@
    <listitem>
      <para>
        This works just like <literal>runCommand</literal>. The only
-       difference is that it also provides a C compiler for your use.
-       To minimize your dependencies, you should only use this if you
-       are sure you will need a C compiler as part of running your command.
+       difference is that it also provides a C compiler in
+       <literal>buildCommand</literal>’s environment. To minimize your
+       dependencies, you should only use this if you are sure you will
+       need a C compiler as part of running your command.
     </para>
    </listitem>
   </varlistentry>
