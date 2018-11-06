From: "David Izquierdo" <david@izquierdofernandez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] Docs: init section Minimal in chapter Profiles
Date: Tue, 06 Nov 2018 12:10:37 +0000
Message-ID: <49821.patch.62e64978d288@nixpkgs.nixlore.dev>
In-Reply-To: <49821@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821/commits/62e64978d288645db71fb54ac7868ae42001320a
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/profiles.xml     |  1 +
 .../manual/configuration/profiles/minimal.xml   | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 nixos/doc/manual/configuration/profiles/minimal.xml

diff --git a/nixos/doc/manual/configuration/profiles.xml b/nixos/doc/manual/configuration/profiles.xml
index 841d8d798199..fb9d0967e61b 100644
--- a/nixos/doc/manual/configuration/profiles.xml
+++ b/nixos/doc/manual/configuration/profiles.xml
@@ -34,4 +34,5 @@
  <xi:include href="profiles/hardened.xml" />
  <xi:include href="profiles/headless.xml" />
  <xi:include href="profiles/installation-device.xml" />
+ <xi:include href="profiles/minimal.xml" />
 </chapter>
diff --git a/nixos/doc/manual/configuration/profiles/minimal.xml b/nixos/doc/manual/configuration/profiles/minimal.xml
new file mode 100644
index 000000000000..a24af21bd7f7
--- /dev/null
+++ b/nixos/doc/manual/configuration/profiles/minimal.xml
@@ -0,0 +1,17 @@
+
+<section xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xmlns:xi="http://www.w3.org/2001/XInclude"
+         version="5.0"
+         xml:id="sec-profile-minimal">
+ <title>Minimal</title>
+ <para>
+  This profile defines a small NixOS configuration. It does not contain any
+  graphical stuff. It's a very short file that enables
+  <link linkend="opt-environment.noXlibs">noXlibs</link>, sets
+  <link linkend="opt-i18n.supportedLocales">i18n.supportedLocales</link>
+  to only support the user-selected locale,
+  <link linkend="opt-documentation.enable">disables packages' documentation
+  </link>, and <link linkend="opt-sound.enable">disables sound</link>.
+ </para>
+</section>
