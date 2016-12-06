From: "David Terry" <davidterry@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: doc: fix missing closing tag
Date: Tue, 06 Dec 2016 23:10:16 +0000
Message-ID: <20957.patch.68dcb2ac7098@nixpkgs.nixlore.dev>
In-Reply-To: <20957@nixpkgs.nixlore.dev>
References: <20957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20957/commits/68dcb2ac7098bba414b1710a265c07c61bac11f3
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/upgrading.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/upgrading.xml b/nixos/doc/manual/installation/upgrading.xml
index cfea359d22b1..c974523f886c 100644
--- a/nixos/doc/manual/installation/upgrading.xml
+++ b/nixos/doc/manual/installation/upgrading.xml
@@ -104,7 +104,7 @@ nixos; nixos-rebuild switch</literal>.</para>
 <note><para>Channels are set per user. This means that running <literal>
 nix-channel --add</literal> as a non root user (or without sudo) will not
 affect configuration in <literal>/etc/nixos/configuration.nix</literal>
-</para><note>
+</para></note>
 
 <warning><para>It is generally safe to switch back and forth between
 channels.  The only exception is that a newer NixOS may also have a
