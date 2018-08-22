From: "Tycho Grouwstra" <tychogrouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos 18.03 install instructions: fix fdisk hex code to ef
Date: Wed, 22 Aug 2018 20:02:25 +0000
Message-ID: <45478.patch.e16c897de50f@nixpkgs.nixlore.dev>
In-Reply-To: <45478@nixpkgs.nixlore.dev>
References: <45478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45478/commits/e16c897de50f22ca0ddd23392590a78bfbd94bb5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 37403a13ea97..f3cbe1879720 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -101,7 +101,7 @@
 > +512M  # <lineannotation>(the size of the UEFI boot partition)</lineannotation>
 > y      # <lineannotation>(optionally confirm removing vfat signature, if you get a warning about it.)</lineannotation>
 > t      # <lineannotation>(change the partition type of the boot partition ...)</lineannotation>
-> 1      # <lineannotation>(... to 'UEFI System'. sometimes instead uses hex code ef instead.)</lineannotation>
+> ef      # <lineannotation>(... to 'UEFI System'. sometimes instead uses hex code 1 instead.)</lineannotation>
 -- for BIOS or UEFI systems
 > n      # <lineannotation>(create a new partition for /swap)</lineannotation>
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
@@ -396,7 +396,7 @@ $ nix-env -i w3m</screen>
 > +512M  # <lineannotation>(the size of the UEFI boot partition)</lineannotation>
 > y      # <lineannotation>(optionally confirm removing vfat signature, if you get a warning about it.)</lineannotation>
 > t      # <lineannotation>(change the partition type of the boot partition ...)</lineannotation>
-> 1      # <lineannotation>(... to 'UEFI System'. sometimes instead uses hex code ef instead.)</lineannotation>
+> ef      # <lineannotation>(... to 'UEFI System'. sometimes instead uses hex code 1 instead.)</lineannotation>
 -- for BIOS or UEFI systems
 > n      # <lineannotation>(create a new partition for /swap)</lineannotation>
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
