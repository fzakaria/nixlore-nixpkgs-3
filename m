From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos doc: mananager -> manager
Date: Tue, 01 May 2018 18:01:41 +0000
Message-ID: <39822.patch.1a18fedae43a@nixpkgs.nixlore.dev>
In-Reply-To: <39822@nixpkgs.nixlore.dev>
References: <39822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39822/commits/1a18fedae43a023da813446034fb2624903de534
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing-from-other-distro.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing-from-other-distro.xml b/nixos/doc/manual/installation/installing-from-other-distro.xml
index 7e6ddb05cd66..e8afb97bcde5 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.xml
+++ b/nixos/doc/manual/installation/installing-from-other-distro.xml
@@ -154,7 +154,7 @@ $ sudo useradd -u 30000 -g nixbld -G nixbld nixbld</screen>
 $ sudo userdel nixbld
 $ sudo groupdel nixbld</screen>
 
-            <para>If you do not wish to keep the Nix package mananager
+            <para>If you do not wish to keep the Nix package manager
                 installed either, run something like <literal>sudo rm -rv
                     ~/.nix-* /nix</literal> and remove the line that the Nix
                 installer added to your <literal>~/.profile</literal>.</para>
