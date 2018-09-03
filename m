From: "Francesco Gazzetta" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos docs: system restart to apply containers nat
Date: Mon, 03 Sep 2018 12:44:58 +0000
Message-ID: <45978.patch.25a14fc261b0@nixpkgs.nixlore.dev>
In-Reply-To: <45978@nixpkgs.nixlore.dev>
References: <45978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45978/commits/25a14fc261b0ffd5a4b157c5f663d025913fc3b5
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/administration/container-networking.xml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/administration/container-networking.xml b/nixos/doc/manual/administration/container-networking.xml
index 4b977d1d82eb..8aca329c8f1f 100644
--- a/nixos/doc/manual/administration/container-networking.xml
+++ b/nixos/doc/manual/administration/container-networking.xml
@@ -52,4 +52,7 @@ $ ping -c1 10.233.4.2
 networking.networkmanager.unmanaged = [ "interface-name:ve-*" ];
 </programlisting>
  </para>
+ <para>
+  You may need to restart your system for the changes to take effect.
+ </para>
 </section>
