From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] nixos-install manual: remove --chroot option
Date: Thu, 03 May 2018 11:24:20 +0000
Message-ID: <39917.patch.73b4f44e7399@nixpkgs.nixlore.dev>
In-Reply-To: <39917@nixpkgs.nixlore.dev>
References: <39917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39917/commits/73b4f44e73999bd282338cf81a97027437ed5e65
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option has been removed from the tool in favour of nixos-enter.
---
 nixos/doc/manual/man-nixos-install.xml | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/nixos/doc/manual/man-nixos-install.xml b/nixos/doc/manual/man-nixos-install.xml
index c9887146989b..d6e70d16098b 100644
--- a/nixos/doc/manual/man-nixos-install.xml
+++ b/nixos/doc/manual/man-nixos-install.xml
@@ -57,9 +57,6 @@
     <arg>
       <arg choice='plain'><option>--show-trace</option></arg>
     </arg>
-    <arg>
-      <arg choice='plain'><option>--chroot</option></arg>
-    </arg>
     <arg>
       <arg choice='plain'><option>--help</option></arg>
     </arg>
@@ -177,14 +174,6 @@ it.</para>
     </listitem>
   </varlistentry>
 
-  <varlistentry>
-    <term><option>--chroot</option></term>
-    <listitem>
-      <para>Chroot into given installation. Any additional arguments passed are going to be executed inside the chroot.
-      </para>
-    </listitem>
-  </varlistentry>
-
   <varlistentry>
     <term><option>--help</option></term>
     <listitem>
