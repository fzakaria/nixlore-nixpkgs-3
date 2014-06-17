From: "Anders Claesson" <akc@akc.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in nixos/doc/manual/installation.xml
Date: Tue, 17 Jun 2014 18:10:16 +0000
Message-ID: <2997.patch.e5abddcb577d@nixpkgs.nixlore.dev>
In-Reply-To: <2997@nixpkgs.nixlore.dev>
References: <2997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2997/commits/e5abddcb577d46937bb3ab3a6b3b45083be6e5e7
X-GitHub-Login: akc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation.xml b/nixos/doc/manual/installation.xml
index fa4b89e6ba84..3da5e3009771 100644
--- a/nixos/doc/manual/installation.xml
+++ b/nixos/doc/manual/installation.xml
@@ -353,7 +353,7 @@ changes:
 
 <title xml:id="sec-booting-from-usb">Booting from a USB stick</title>
 
-<para>For systems withoua CD drive, the NixOS livecd can be booted from
+<para>For systems without CD drive, the NixOS livecd can be booted from
 a usb stick. For non-UEFI installations,
 <link xlink:href="http://unetbootin.sourceforge.net/">unetbootin</link>
 will work. For UEFI installations, you should mount the ISO, copy its contents
