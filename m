From: "Tycho Grouwstra" <tychogrouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] 18.03 install instructions: remove vfat signature
Date: Wed, 22 Aug 2018 20:02:22 +0000
Message-ID: <45478.patch.527c2849e78e@nixpkgs.nixlore.dev>
In-Reply-To: <45478@nixpkgs.nixlore.dev>
References: <45478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45478/commits/527c2849e78edc171a46240ebb0018be5652c6de
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 0ec462e494b5..17e422e10edb 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -390,7 +390,7 @@ $ nix-env -i w3m</screen>
 > 3      # <lineannotation>(make it a partition number 3)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 > +512M  # <lineannotation>(the size of the UEFI boot partition)</lineannotation>
-> n      # <lineannotation>(ignore optional warning 'Partition #3 contains a vfat signature', if you get it.)</lineannotation>
+> y      # <lineannotation>(optionally confirm removing vfat signature, if you get a warning about it.)</lineannotation>
 > t      # <lineannotation>(change the partition type of the boot partition ...)</lineannotation>
 > 1      # <lineannotation>(... to 'UEFI System'. sometimes instead uses hex code ef instead.)</lineannotation>
 -- for BIOS or UEFI systems
