From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rl-2003: qa touchups
Date: Fri, 10 Apr 2020 19:18:46 +0000
Message-ID: <84930.patch.7c9f30befaa5@nixpkgs.nixlore.dev>
In-Reply-To: <84930@nixpkgs.nixlore.dev>
References: <84930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84930/commits/7c9f30befaa5360a9c3d7d566fdf1922f84ee6c5
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/82777
---
 nixos/doc/manual/release-notes/rl-2003.xml | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
index e359f904538c..8407d7adbdca 100644
--- a/nixos/doc/manual/release-notes/rl-2003.xml
+++ b/nixos/doc/manual/release-notes/rl-2003.xml
@@ -291,16 +291,6 @@ See https://github.com/NixOS/nixpkgs/pull/71684 for details.
        <filename>./services/networking/go-shadowsocks2.nix</filename>
      </para>
    </listitem>
-   <listitem>
-     <para>
-       <filename>./services/networking/ntp/chrony.nix</filename>
-     </para>
-   </listitem>
-   <listitem>
-     <para>
-       <filename>./services/networking/ntp/ntpd.nix</filename>
-     </para>
-   </listitem>
    <listitem>
      <para>
        <filename>./services/networking/ntp/openntpd.nix</filename>
