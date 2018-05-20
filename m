From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] nixos-install manual: remove --chroot option
Date: Sun, 20 May 2018 22:56:40 +0000
Message-ID: <40844.patch.4647755b9fd4@nixpkgs.nixlore.dev>
In-Reply-To: <40844@nixpkgs.nixlore.dev>
References: <40844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40844/commits/4647755b9fd44f37ce6361597c7ac4694d14a742
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option has been removed from the tool in favour of nixos-enter.

(cherry picked from commit 152454d9875cc1df645c5aa01ec41451d985199f)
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
