From: "Marko Pilop" <pilop@mediapeers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] replace ampersand
Date: Wed, 09 Oct 2019 14:43:28 +0000
Message-ID: <70859.patch.0f72b0890089@nixpkgs.nixlore.dev>
In-Reply-To: <70859@nixpkgs.nixlore.dev>
References: <70859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70859/commits/0f72b0890089f3034598063bf3848999fcd4b760
X-GitHub-Login: pille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing-loopback.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing-loopback.xml b/nixos/doc/manual/installation/installing-loopback.xml
index d50fcfc05ba6..1aa892e4311c 100644
--- a/nixos/doc/manual/installation/installing-loopback.xml
+++ b/nixos/doc/manual/installation/installing-loopback.xml
@@ -14,7 +14,7 @@
 
 <screen>
 <prompt>$ </prompt>cd /boot
-<prompt>$ </prompt>mkdir -p iso && cd iso
+<prompt>$ </prompt>mkdir -p iso; cd iso
 <prompt>$ </prompt>wget https://releases.nixos.org/nixos/unstable/nixos-20.03pre196201.07d4df59626/nixos-graphical-20.03pre196201.07d4df59626-x86_64-linux.iso
 <prompt>$ </prompt>cd ../grub
 <prompt>$ </prompt>wget "https://git.savannah.gnu.org/gitweb/?p=grub.git;a=blob_plain;f=docs/autoiso.cfg;hb=HEAD"
