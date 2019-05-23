From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/doc: add section about avahi changes
Date: Thu, 23 May 2019 13:03:44 +0000
Message-ID: <61945.patch.711fdf3645ff@nixpkgs.nixlore.dev>
In-Reply-To: <61945@nixpkgs.nixlore.dev>
References: <61945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61945/commits/711fdf3645ff0e4e2c2052cf0f4b37e073ee6e5d
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1909.xml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index ead8f3abd8b2..dffe5a531b2e 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -154,6 +154,18 @@
      </listitem>
     </itemizedlist>
    </listitem>
+   <listitem>
+    <para>
+     The package <literal>avahi</literal> is now built using the well-known
+     location <literal>/etc/avahi/services</literal> for looking up service
+     definitions. Additionally the module <option>avahi</option> now supports
+     custom service definitions via
+     <option>services.avahi.extraServiceFiles</option>, wich are then placed
+     in the aforementioned directory. See <citerefentry>
+     <refentrytitle>avahi.service</refentrytitle><manvolnum>5</manvolnum>
+     </citerefentry> for more information on custom service definitions.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
