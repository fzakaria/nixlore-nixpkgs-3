From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add changelog for container config
Date: Mon, 19 Sep 2016 09:01:59 +0000
Message-ID: <18756.patch.ac8273f48d75@nixpkgs.nixlore.dev>
In-Reply-To: <18756@nixpkgs.nixlore.dev>
References: <18756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18756/commits/ac8273f48d7592af09492ff390b3a30da4b27177
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1609.xml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1609.xml b/nixos/doc/manual/release-notes/rl-1609.xml
index 988e57caf105..fe55a0e801f7 100644
--- a/nixos/doc/manual/release-notes/rl-1609.xml
+++ b/nixos/doc/manual/release-notes/rl-1609.xml
@@ -135,6 +135,13 @@ following incompatible changes:</para>
   (<literal>networking.firewall.logReversePathDrops</literal>) for easier
   debugging.</para></listitem>
 
+  <listitem><para>Containers configuration within
+  <literal>containers.&lt;name&gt;.config</literal> is now properly
+  typed and checked. In particular, partial configurations are merged
+  correctly.
+  (<link xlink:href="https://github.com/NixOS/nixpkgs/pull/17365">#17365</link>)
+  </para></listitem>
+
 </itemizedlist>
 
 
