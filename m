From: "Georges Dubus" <georges.dubus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed a code typo in the documentation
Date: Sun, 29 Dec 2013 10:47:38 +0000
Message-ID: <1420.patch.2ffab7ba6a1f@nixpkgs.nixlore.dev>
In-Reply-To: <1420@nixpkgs.nixlore.dev>
References: <1420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1420/commits/2ffab7ba6a1f2290e37ca70f927366f28c6a606e
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration.xml b/nixos/doc/manual/configuration.xml
index 9bca53ae9040..e6d7dee251af 100644
--- a/nixos/doc/manual/configuration.xml
+++ b/nixos/doc/manual/configuration.xml
@@ -1235,7 +1235,7 @@ with other kernel modules.</para>
 <para>On 64-bit systems, if you want full acceleration for 32-bit
 programs such as Wine, you should also set the following:
 <programlisting>
-service.xserver.driSupport32Bit = true;
+services.xserver.driSupport32Bit = true;
 </programlisting>
 </para>
 
