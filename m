From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/meta.xml: don't encourage users to add a meta.version attribute
Date: Tue, 05 Jan 2016 11:39:36 +0000
Message-ID: <12156.patch.5d482336b9d7@nixpkgs.nixlore.dev>
In-Reply-To: <12156@nixpkgs.nixlore.dev>
References: <12156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12156/commits/5d482336b9d724364b95cc21b050c55bcfbe21b0
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That attribute is completely redundant since it just duplicates information
from "name".

Cc: @7c6f434c who added that section in e39b1f4ec8740e7dd34185c38464db5ac814eed5.
---
 doc/meta.xml | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/doc/meta.xml b/doc/meta.xml
index ea8a363f0fd3..5266d83aea68 100644
--- a/doc/meta.xml
+++ b/doc/meta.xml
@@ -112,11 +112,6 @@ meta-attributes</title>
     package.</para></listitem>
   </varlistentry>
 
-  <varlistentry>
-    <term><varname>version</varname></term>
-    <listitem><para>Package version.</para></listitem>
-  </varlistentry>
-
   <varlistentry>
     <term><varname>branch</varname></term>
     <listitem><para>Release branch. Used to specify that a package is not
