From: "LXK" <lxk@droidcraft.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] typo, based on issue, instead of actual config
Date: Sat, 11 Feb 2017 10:38:17 +0000
Message-ID: <22659.patch.a8bbe8ce9b60@nixpkgs.nixlore.dev>
In-Reply-To: <22659@nixpkgs.nixlore.dev>
References: <22659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22659/commits/a8bbe8ce9b60fcc90501600d6959b852e3e202b3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/luks-file-systems.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/luks-file-systems.xml b/nixos/doc/manual/configuration/luks-file-systems.xml
index 851f12d033e9..36db428cdd9e 100644
--- a/nixos/doc/manual/configuration/luks-file-systems.xml
+++ b/nixos/doc/manual/configuration/luks-file-systems.xml
@@ -38,7 +38,7 @@ fileSystems."/".device = "/dev/mapper/crypted";
 </programlisting>
 
 If you are using grub as a boot loader, make sure to add the following configuration option
-<programlisting>boot.grub.enableCryptodisk = true;</programlisting>
+<programlisting>boot.loader.grub.enableCryptodisk = true;</programlisting>
 
 </para>
 
