From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: Obtaining NixOS: New link to section in wiki.
Date: Thu, 04 Jan 2018 00:47:19 +0000
Message-ID: <33406.patch.0e6346f16a99@nixpkgs.nixlore.dev>
In-Reply-To: <33406@nixpkgs.nixlore.dev>
References: <33406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33406/commits/0e6346f16a9989a9c218b13875c466e0ba3134dd
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a link to the new section in the new wiki that refers to the
same contents as the previously removed link.
---
 nixos/doc/manual/installation/obtaining.xml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/installation/obtaining.xml b/nixos/doc/manual/installation/obtaining.xml
index c19508f21615..9b2b474c60ce 100644
--- a/nixos/doc/manual/installation/obtaining.xml
+++ b/nixos/doc/manual/installation/obtaining.xml
@@ -14,6 +14,9 @@ image to CD and booting from that is probably the easiest option.
 Most people will need to prepare a USB stick to boot from.
 <xref linkend="sec-booting-from-usb"/> describes the preferred method
 to prepare a USB stick.
+A number of alternative methods are presented in the <link
+xlink:href="https://nixos.wiki/wiki/NixOS_Installation_Guide#Making_the_installation_media">NixOS
+Wiki</link>.</para>
 
 <para>As an alternative to installing NixOS yourself, you can get a
 running NixOS system through several other means:
