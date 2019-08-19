From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos release notes: mention systemd.packages changes
Date: Mon, 19 Aug 2019 12:28:40 +0000
Message-ID: <66910.patch.247eb30361e0@nixpkgs.nixlore.dev>
In-Reply-To: <66910@nixpkgs.nixlore.dev>
References: <66910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66910/commits/247eb30361e0e7ea8d5fc2a7afbe7946d092331d
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1909.xml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index ca2f26ec4a82..b780cba357e8 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -436,6 +436,13 @@
      but <literal>lib.forEach</literal> is preferred over <literal>lib.flip map</literal>.
     </para>
    </listitem>
+  <listitem>
+   <para>
+    <literal>systemd.packages</literal> option now also supports generators and
+    shutdown scripts. Old <literal>systemd.generator-packages</literal> option has
+    been removed.
+   </para>
+  </listitem>
   </itemizedlist>
  </section>
 </section>
