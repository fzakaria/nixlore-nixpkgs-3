From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] doc/platform-notes: reword xcode warning
Date: Mon, 19 Nov 2018 05:24:38 +0000
Message-ID: <50674.patch.ee58ab3cb9e7@nixpkgs.nixlore.dev>
In-Reply-To: <50674@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674/commits/ee58ab3cb9e727444e92ed992c02ef75d4356d6a
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xcbuild doesn’t work exactly like xcode in some ways.
---
 doc/platform-notes.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/platform-notes.xml b/doc/platform-notes.xml
index b27f24875759..6050271dbf6f 100644
--- a/doc/platform-notes.xml
+++ b/doc/platform-notes.xml
@@ -96,8 +96,8 @@
     </programlisting>
     <para>
      The package <literal>xcbuild</literal> can be used to build projects that
-     really depend on Xcode, however projects that build some kind of graphical
-     interface won't work without using Xcode in an impure way.
+     really depend on Xcode. However, this replacement is not 100%
+     compatible with Xcode and can occasionally cause issues.
     </para>
    </listitem>
   </itemizedlist>
