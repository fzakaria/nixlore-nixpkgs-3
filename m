From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Switch to plaintext changelog link in the example.
Date: Sun, 28 Apr 2019 12:53:24 +0000
Message-ID: <60371.patch.7f1a66b9882f@nixpkgs.nixlore.dev>
In-Reply-To: <60371@nixpkgs.nixlore.dev>
References: <60371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60371/commits/7f1a66b9882f799e7644ffa82fd5e9aa76b5c0a4
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: 7c6f434c <7c6f434c@mail.ru>
---
 doc/meta.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/meta.xml b/doc/meta.xml
index cf164dbf4e0a..ccbc812a862f 100644
--- a/doc/meta.xml
+++ b/doc/meta.xml
@@ -159,7 +159,7 @@ hello-2.3  A program that produces a familiar, friendly greeting
       A link or a list of links to the location of Changelog for a package.
      A link may use expansion to refer to the correct changelog version.
              Example:
-      <literal>"http://git.savannah.gnu.org/cgit/hello.git/tree/NEWS?h=v${version}"</literal>
+      <literal>"https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}"</literal>
      </para>
     </listitem>
    </varlistentry>
