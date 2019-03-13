From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/manual: fix typo
Date: Wed, 13 Mar 2019 05:26:03 +0000
Message-ID: <57561.patch.bd9b82dece4f@nixpkgs.nixlore.dev>
In-Reply-To: <57561@nixpkgs.nixlore.dev>
References: <57561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57561/commits/bd9b82dece4f652dc27e66e0d62b200accf4cb88
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/x-windows.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
index 4d27375142fc..39b69ce238a3 100644
--- a/nixos/doc/manual/configuration/x-windows.xml
+++ b/nixos/doc/manual/configuration/x-windows.xml
@@ -73,7 +73,7 @@
   <para>
   To enable auto-login, you need to define your default window manager and
   desktop environment. If you wanted no desktop environment and i3 as your your
-  windowzmanager, you'd define:
+  window manager, you'd define:
 <programlisting>
 <xref linkend="opt-services.xserver.desktopManager.default"/> = "none";
 <xref linkend="opt-services.xserver.windowManager.default"/> = "i3";
