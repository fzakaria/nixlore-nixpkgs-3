From: "Nicolas B. Pierron" <nicolas.b.pierron@nbp.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Fix nixpkgs manual generation, missing para closing tag.
Date: Sat, 17 Dec 2016 19:42:38 +0000
Message-ID: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
In-Reply-To: <21243@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243/commits/87982644d20eac36fc6048697656d0e86b599d52
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/overlays.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/overlays.xml b/doc/overlays.xml
index c20045b217bd..cb54c33cf65f 100644
--- a/doc/overlays.xml
+++ b/doc/overlays.xml
@@ -29,12 +29,12 @@ first one present is considered, and all the rest are ignored:
   <listitem>
 
     <para>In the directory pointed by the environment variable
-<varname>NIXPKGS_OVERLAYS</varname>.
+    <varname>NIXPKGS_OVERLAYS</varname>.</para>
   </listitem>
 
   <listitem>
 
-    <para>In the directory <filename>~/.nixpkgs/overlays/</filename>.
+    <para>In the directory <filename>~/.nixpkgs/overlays/</filename>.</para>
   </listitem>
 
 </orderedlist>
