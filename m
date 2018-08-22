From: "Tycho Grouwstra" <tychogrouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos 18.03 install instructions: add missing `p`
Date: Wed, 22 Aug 2018 20:02:24 +0000
Message-ID: <45478.patch.110c52e780e7@nixpkgs.nixlore.dev>
In-Reply-To: <45478@nixpkgs.nixlore.dev>
References: <45478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45478/commits/110c52e780e7a538deae31372659739a1584e7a3
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.xml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 887aa7c0036f..37403a13ea97 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -109,6 +109,7 @@
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 > +8G    # <lineannotation>(the size of the swap partition)</lineannotation>
 > n      # <lineannotation>(create a new partition for /)</lineannotation>
+>        # <lineannotation>(accept default partition type primary)</lineannotation>
 > 1      # <lineannotation>(make it a partition number 1)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 >        # <lineannotation>(press enter to accept the default and use the rest of the remaining space)</lineannotation>
@@ -403,6 +404,7 @@ $ nix-env -i w3m</screen>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 > +8G    # <lineannotation>(the size of the swap partition)</lineannotation>
 > n      # <lineannotation>(create a new partition for /)</lineannotation>
+>        # <lineannotation>(accept default partition type primary)</lineannotation>
 > 1      # <lineannotation>(make it a partition number 1)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 >        # <lineannotation>(press enter to accept the default and use the rest of the remaining space)</lineannotation>
