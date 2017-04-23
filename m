From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixpkgs manual: Remove obsolete warning (#21117)
Date: Sun, 23 Apr 2017 21:29:29 +0000
Message-ID: <25162.patch.5f044dcfa563@nixpkgs.nixlore.dev>
In-Reply-To: <25162@nixpkgs.nixlore.dev>
References: <25162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25162/commits/5f044dcfa5636e813dfd2b0253cc5ac889e9e8d4
X-GitHub-Login: drawnwren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #815 has already been cherry-picked into the default nix version 1.11.8.
---
 doc/multiple-output.xml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/doc/multiple-output.xml b/doc/multiple-output.xml
index b7a363c750e6..a81ad6ca9eb4 100644
--- a/doc/multiple-output.xml
+++ b/doc/multiple-output.xml
@@ -16,7 +16,6 @@
 
 <section><title>Installing a split package</title>
   <para>When installing a package via <varname>systemPackages</varname> or <command>nix-env</command> you have several options:</para>
-  <warning><para>Currently <command>nix-env</command> almost always installs all outputs until https://github.com/NixOS/nix/pull/815 gets merged.</para></warning>
   <itemizedlist>
     <listitem><para>You can install particular outputs explicitly, as each is available in the Nix language as an attribute of the package.  The <varname>outputs</varname> attribute contains a list of output names.</para></listitem>
     <listitem><para>You can let it use the default outputs.  These are handled by <varname>meta.outputsToInstall</varname> attribute that contains a list of output names.</para>
