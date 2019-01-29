From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] release-notes: add note about openmpi-4.0.0 upgrade.
Date: Tue, 29 Jan 2019 10:43:59 +0000
Message-ID: <54877.patch.c26a79a5568a@nixpkgs.nixlore.dev>
In-Reply-To: <54877@nixpkgs.nixlore.dev>
References: <54877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54877/commits/c26a79a5568aec6dadf962d5a20121bbfee73461
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add link to openmpi upgrade guide, regarding deprecated MPI-1 symbols.
---
 nixos/doc/manual/release-notes/rl-1903.xml | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index fc3d75f32cf0..c32c0fc14cb8 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -618,7 +618,7 @@
         The kubernetes module does no longer add the kubernetes package to
         <varname>environment.systemPackages</varname> implicitly.
       </para>
-    </listitem>    
+    </listitem>
     <listitem>
       <para>
         The <literal>intel</literal> driver has been removed from the default list of
@@ -634,6 +634,13 @@
         details in an existing one)
       </para>
    </listitem>
+   <listitem>
+     <para>
+       Openmpi has been updated to version 4.0.0, which removes some deprecated MPI-1 symbols.
+       This may break some older applications that still rely on those symbols.
+       An upgrade guide can be found <link xlink:href="https://www.open-mpi.org/faq/?category=mpi-removed">here</link>.
+     </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
