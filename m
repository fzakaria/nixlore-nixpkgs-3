From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] manual: revert change of `hello` homepage.
Date: Tue, 29 May 2018 17:03:39 +0000
Message-ID: <41215.patch.f0a4ca63f2b8@nixpkgs.nixlore.dev>
In-Reply-To: <41215@nixpkgs.nixlore.dev>
References: <41215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41215/commits/f0a4ca63f2b810e52b4d103a02ac970498e7a986
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is used more then in one place, so probably deserves a separate PR.
---
 doc/meta.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/meta.xml b/doc/meta.xml
index a20cce8c1240..15cd017e6d52 100644
--- a/doc/meta.xml
+++ b/doc/meta.xml
@@ -131,7 +131,7 @@ hello-2.3  A program that produces a familiar, friendly greeting
     <listitem>
      <para>
       The package’s homepage. Example:
-      <literal>https://www.gnu.org/software/hello/</literal>
+      <literal>https://www.gnu.org/software/hello/manual/</literal>
      </para>
     </listitem>
    </varlistentry>
