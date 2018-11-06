From: "David Izquierdo" <david@izquierdofernandez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] Docs: init section Demo in chapter Profiles
Date: Tue, 06 Nov 2018 12:10:31 +0000
Message-ID: <49821.patch.40f2cdb302e0@nixpkgs.nixlore.dev>
In-Reply-To: <49821@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821/commits/40f2cdb302e098007e0de8457e3f98284ffdcf86
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/profiles.xml      |  1 +
 nixos/doc/manual/configuration/profiles/demo.xml | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 nixos/doc/manual/configuration/profiles/demo.xml

diff --git a/nixos/doc/manual/configuration/profiles.xml b/nixos/doc/manual/configuration/profiles.xml
index bbc9e84392a7..0e82ccbd61f7 100644
--- a/nixos/doc/manual/configuration/profiles.xml
+++ b/nixos/doc/manual/configuration/profiles.xml
@@ -28,4 +28,5 @@
  <xi:include href="profiles/all-hardware.xml" />
  <xi:include href="profiles/base.xml" />
  <xi:include href="profiles/clone-config.xml" />
+ <xi:include href="profiles/demo.xml" />
 </chapter>
diff --git a/nixos/doc/manual/configuration/profiles/demo.xml b/nixos/doc/manual/configuration/profiles/demo.xml
new file mode 100644
index 000000000000..5bae83f17a55
--- /dev/null
+++ b/nixos/doc/manual/configuration/profiles/demo.xml
@@ -0,0 +1,13 @@
+
+<section xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xmlns:xi="http://www.w3.org/2001/XInclude"
+         version="5.0"
+         xml:id="sec-profile-demo">
+ <title>Demo</title>
+ <para>
+  This profile just enables a "demo" user, with password "demo", uid 1000, wheel
+  group and <link linkend="opt-services.xserver.displayManager.sddm.autoLogin">
+   autologin in the SDDM display manager</link>.
+ </para>
+</section>
