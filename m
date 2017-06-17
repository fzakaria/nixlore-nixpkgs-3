From: =?utf-8?q?Manuel_B=C3=A4renz?= <maths@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Manual: Add paragraph on xserver keyboard layout
Date: Sat, 17 Jun 2017 19:44:31 +0000
Message-ID: <26677.patch.858c47c18e02@nixpkgs.nixlore.dev>
In-Reply-To: <26677@nixpkgs.nixlore.dev>
References: <26677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26677/commits/858c47c18e02535621b12ff3ceedf6c52efe39ac
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/x-windows.xml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
index 4a73695e0942..fc6082ce3afd 100644
--- a/nixos/doc/manual/configuration/x-windows.xml
+++ b/nixos/doc/manual/configuration/x-windows.xml
@@ -45,6 +45,13 @@ services.xserver.displayManager.lightdm.enable = true;
 </programlisting>
 </para>
 
+<para>You can set the keyboard layout (and optionally the layout variant):
+<programlisting>
+services.xserver.layout = "de";
+services.xserver.xkbVariant = "neo";
+</programlisting>
+</para>
+
 <para>The X server is started automatically at boot time.  If you
 don’t want this to happen, you can set:
 <programlisting>
