From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] [ci skip] Added paragraph about where to find licenses
Date: Sun, 25 Jan 2015 12:49:49 +0000
Message-ID: <5953.patch.bd1b164ac0d5@nixpkgs.nixlore.dev>
In-Reply-To: <5953@nixpkgs.nixlore.dev>
References: <5953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5953/commits/bd1b164ac0d5193761ceaf8c5a000288a960afde
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packageconfig.xml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/doc/packageconfig.xml b/doc/packageconfig.xml
index 8426fc050e8b..ac0fdd33ee79 100644
--- a/doc/packageconfig.xml
+++ b/doc/packageconfig.xml
@@ -60,6 +60,14 @@
         </listitem>
     </itemizedlist>
 
+    <para>
+        A complete list of licenses can be found in the file
+        <programlisting>
+            lib/licenses.nix
+        </programlisting>
+        of the nix package tree.
+    </para>
+
     <para>
         To apply the configuration to the package manager, you have to emit the
         <programlisting>
