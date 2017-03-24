From: "Aleksey Kladov" <aleksey.kladov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: clarify UEFI bootloader setup
Date: Fri, 24 Mar 2017 21:53:22 +0000
Message-ID: <24304.patch.edac1d3e7a2c@nixpkgs.nixlore.dev>
In-Reply-To: <24304@nixpkgs.nixlore.dev>
References: <24304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24304/commits/edac1d3e7a2c319ee748882fc57d0dcb304d7591
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing-uefi.xml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing-uefi.xml b/nixos/doc/manual/installation/installing-uefi.xml
index 927648febc50..0d3eaa8bb1fb 100644
--- a/nixos/doc/manual/installation/installing-uefi.xml
+++ b/nixos/doc/manual/installation/installing-uefi.xml
@@ -26,7 +26,8 @@ changes:
     <literal>vfat</literal> filesystem.</para>
   </listitem>
   <listitem>
-    <para>You must set <option>boot.loader.systemd-boot.enable</option> to
+    <para>Instead of <option>boot.loader.grub.device</option>,
+    you must set <option>boot.loader.systemd-boot.enable</option> to
     <literal>true</literal>. <command>nixos-generate-config</command>
     should do this automatically for new configurations when booted in
     UEFI mode.</para>
