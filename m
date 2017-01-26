From: "Paul Kinsky" <pkinsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrap added notes in <note>
Date: Thu, 26 Jan 2017 23:15:51 +0000
Message-ID: <22183.patch.efe2740f8ef3@nixpkgs.nixlore.dev>
In-Reply-To: <22183@nixpkgs.nixlore.dev>
References: <22183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22183/commits/efe2740f8ef3169457980c42d0f0873b3ec94455
X-GitHub-Login: inanna-malick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions.xml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/functions.xml b/doc/functions.xml
index b679aea34bc8..7a338df0a071 100644
--- a/doc/functions.xml
+++ b/doc/functions.xml
@@ -525,15 +525,20 @@
   </para>
 	
 	
+	
+  <note>
   <para>
   If you see errors similar to <literal>getProtocolByName: does not exist (no such protocol name: tcp)</literal>
   you may need to add <literal>pkgs.iana_etc</literal> to <varname>contents</varname>.
   </para>
+  </note>
 	
+  <note>
   <para>
   If you see errors similar to <literal>Error_Protocol ("certificate has unknown CA",True,UnknownCa)</literal>
   you may need to add <literal>pkgs.cacert</literal> to <varname>contents</varname>.
   </para>
+  </note>
 
 </section>
 
