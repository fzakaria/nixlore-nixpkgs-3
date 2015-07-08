From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] language support python docs wrong statement
Date: Wed, 08 Jul 2015 12:54:02 +0000
Message-ID: <8703.patch.b30cab15ea64@nixpkgs.nixlore.dev>
In-Reply-To: <8703@nixpkgs.nixlore.dev>
References: <8703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8703/commits/b30cab15ea64ae7f701626524bcf522a21fcc284
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove wrong line about propagatedBuildInputs.
---
 doc/language-support.xml | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/doc/language-support.xml b/doc/language-support.xml
index 798988274ecd..9117af864add 100644
--- a/doc/language-support.xml
+++ b/doc/language-support.xml
@@ -1,3 +1,4 @@
+
 <chapter xmlns="http://docbook.org/ns/docbook"
          xmlns:xlink="http://www.w3.org/1999/xlink"
          xml:id="chap-language-support">
@@ -341,8 +342,6 @@ twisted = buildPythonPackage {
   <para>By default <varname>doCheck = true</varname> is set and tests are run with
   <literal>${python.interpreter} setup.py test</literal> command in <varname>checkPhase</varname>.</para>
 
-  <para><varname>propagatedBuildInputs</varname> packages are propagated to the user environment.</para>
-
   <para>
     As in Perl, dependencies on other Python packages can be specified in the
     <varname>buildInputs</varname> and
