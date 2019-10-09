From: "Olgierd \"Allgreed\" Kasprowicz" <olixem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add a hint on Virtualbox machine setup
Date: Wed, 09 Oct 2019 22:52:40 +0000
Message-ID: <70886.patch.3fd657f421f8@nixpkgs.nixlore.dev>
In-Reply-To: <70886@nixpkgs.nixlore.dev>
References: <70886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70886/commits/3fd657f421f87820b926e0acf629a4905c8b330a
X-GitHub-Login: allgreed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default VMSVGA is set, which causes failure upon X startup.
---
 .../doc/manual/installation/installing-virtualbox-guest.xml  | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/doc/manual/installation/installing-virtualbox-guest.xml b/nixos/doc/manual/installation/installing-virtualbox-guest.xml
index 5c86eacfbf45..0ba909fa953f 100644
--- a/nixos/doc/manual/installation/installing-virtualbox-guest.xml
+++ b/nixos/doc/manual/installation/installing-virtualbox-guest.xml
@@ -47,6 +47,11 @@
     acceleration
    </para>
   </listitem>
+  <listitem>
+   <para>
+    Click on Settings / Display / Screen and select VBoxVGA as Graphics Controller
+   </para>
+  </listitem>
   <listitem>
    <para>
     Save the settings, start the virtual machine, and continue installation
