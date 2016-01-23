From: "Benjamin Staffin" <bstaffin@fitbit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: Mention autoreconfHook in Package Setup Hooks
Date: Sat, 23 Jan 2016 22:50:23 +0000
Message-ID: <12581.patch.420bb27a7be8@nixpkgs.nixlore.dev>
In-Reply-To: <12581@nixpkgs.nixlore.dev>
References: <12581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12581/commits/420bb27a7be8e540ee981ba64931eb704ce52199
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index bab4a8b292e4..f8d9acb2fb0c 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -1243,6 +1243,14 @@ echo @foo@
     environment variable.</para></listitem>
   </varlistentry>
 
+  <varlistentry>
+    <term>Autoconf</term>
+    <listitem><para>The <varname>autoreconfHook</varname> derivation adds
+    <varname>autoreconfPhase</varname>, which runs autoreconf, libtoolize and
+    automake, essentially preparing the configure script in autotools-based
+    builds.</para></listitem>
+  </varlistentry>
+
   <varlistentry>
     <term>libxml2</term>
     <listitem><para>Adds every file named
