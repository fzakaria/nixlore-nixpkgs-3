From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix minor typo.
Date: Fri, 19 Dec 2014 15:32:31 +0000
Message-ID: <5399.patch.8178fd285f60@nixpkgs.nixlore.dev>
In-Reply-To: <5399@nixpkgs.nixlore.dev>
References: <5399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5399/commits/8178fd285f603daa75fd6708d6c8031d86f6d07a
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/language-support.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/language-support.xml b/doc/language-support.xml
index e1049534c6b4..4446e9ee382b 100644
--- a/doc/language-support.xml
+++ b/doc/language-support.xml
@@ -502,7 +502,7 @@ exist in community to help save time. No tool is preferred at the moment.
 <section xml:id="python-development"><title>Development</title>
 
   <para>
-    To develop Python packages <function>bulidPythonPackage</function> has
+    To develop Python packages <function>buildPythonPackage</function> has
     additional logic inside <varname>shellPhase</varname> to run
     <command>${python.interpreter} setup.py develop</command> for the package.
   </para>
