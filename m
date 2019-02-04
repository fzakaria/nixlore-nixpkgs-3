From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/redmine: add comment about default redmine package to 19.03 release notes
Date: Mon, 04 Feb 2019 21:46:36 +0000
Message-ID: <55234.patch.761efc478010@nixpkgs.nixlore.dev>
In-Reply-To: <55234@nixpkgs.nixlore.dev>
References: <55234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55234/commits/761efc4780103d4cdb209db16c433d116e5f0905
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 6c45301b91e1..2af2d88faad8 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -476,6 +476,13 @@
      </para>
     </note>
    </listitem>
+   <listitem>
+      <para>
+        New installs of NixOS will default to the Redmine 4.x series unless otherwise specified in
+        <literal>services.redmine.package</literal> while existing installs of NixOS will default to
+        the Redmine 3.x series.
+      </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
