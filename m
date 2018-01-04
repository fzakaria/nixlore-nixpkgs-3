From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: Obtaining NixOS now refers to USB media creation chapter.
Date: Thu, 04 Jan 2018 00:47:18 +0000
Message-ID: <33406.patch.dd602120a02a@nixpkgs.nixlore.dev>
In-Reply-To: <33406@nixpkgs.nixlore.dev>
References: <33406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33406/commits/dd602120a02a3a9c239d56c3c17103f3df56f4f0
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This:

 * Removes contradiction with information in the later paragraph.
 * Removes a dead link to the Wiki.
---
 nixos/doc/manual/installation/obtaining.xml | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/installation/obtaining.xml b/nixos/doc/manual/installation/obtaining.xml
index 20a4838be880..c19508f21615 100644
--- a/nixos/doc/manual/installation/obtaining.xml
+++ b/nixos/doc/manual/installation/obtaining.xml
@@ -12,12 +12,8 @@ download page</link>.  There are a number of installation options.  If
 you happen to have an optical drive and a spare CD, burning the
 image to CD and booting from that is probably the easiest option.
 Most people will need to prepare a USB stick to boot from.
-Unetbootin is recommended and the process is described in brief below.
-Note that systems which use UEFI require some additional manual steps.
-If you run into difficulty a number of alternative methods are presented
-in the <link
-xlink:href="https://nixos.org/wiki/Installing_NixOS_from_a_USB_stick">NixOS
-Wiki</link>.</para>
+<xref linkend="sec-booting-from-usb"/> describes the preferred method
+to prepare a USB stick.
 
 <para>As an alternative to installing NixOS yourself, you can get a
 running NixOS system through several other means:
