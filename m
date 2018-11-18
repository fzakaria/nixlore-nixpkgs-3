From: "Ben Blaxill" <ben.blaxill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add release notes
Date: Sun, 18 Nov 2018 23:10:15 +0000
Message-ID: <50641.patch.b48c6d051bc6@nixpkgs.nixlore.dev>
In-Reply-To: <50641@nixpkgs.nixlore.dev>
References: <50641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50641/commits/b48c6d051bc621a8f4fe5f5ebf2a846c97dfa971
X-GitHub-Login: blaxill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index a1f715a3adf1..82f040d668fe 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -220,6 +220,13 @@
      reset to the default value (<literal>false</literal>).
     </para>
    </listitem>
+   <listitem>
+    <para>
+     NixOS global firewall allow options (<literal>networking.firewall.allow*</literal>)
+     are now preserved when setting interface specific rules such as
+     <literal>networking.firewall.interfaces.en0.allow*</literal>.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 
