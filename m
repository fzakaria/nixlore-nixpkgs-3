From: "Zetok Zalbavar" <zetok@openmailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gresecurity: correct kernel parameter docs to use an existing option
Date: Sun, 12 Mar 2017 08:06:28 +0000
Message-ID: <23789.patch.2c1749047456@nixpkgs.nixlore.dev>
In-Reply-To: <23789@nixpkgs.nixlore.dev>
References: <23789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23789/commits/2c1749047456d62194d6dbbe7c5797867d70e17b
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/grsecurity.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/grsecurity.xml b/nixos/modules/security/grsecurity.xml
index 07a61919ab42..620e8f653f99 100644
--- a/nixos/modules/security/grsecurity.xml
+++ b/nixos/modules/security/grsecurity.xml
@@ -312,7 +312,7 @@
       Overflows in boot critical code (e.g., the root filesystem module) can
       render the system unbootable.  Work around by setting
       <programlisting>
-        boot.kernel.kernelParams = [ "pax_size_overflow_report_only" ];
+        boot.kernelParams = [ "pax_size_overflow_report_only" ];
       </programlisting>
     </para></listitem>
 
