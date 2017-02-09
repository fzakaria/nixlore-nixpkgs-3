From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add documentation for XFCE
Date: Thu, 09 Feb 2017 17:32:28 +0000
Message-ID: <22491.c278713649@nixpkgs.nixlore.dev>
In-Reply-To: <22491@nixpkgs.nixlore.dev>
References: <22491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22491#issuecomment-278713649
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/nixos/doc/manual/configuration/xfce.xml b/nixos/doc/manual/configuration/xfce.xml
index d406616bae..ac9b784824 100644
--- a/nixos/doc/manual/configuration/xfce.xml
+++ b/nixos/doc/manual/configuration/xfce.xml
@@ -34,7 +34,7 @@
         XFCE programs are not installed automatically.
         To install them manually (system wide), put them into your
         <literal>environment.systemPackages</literal>-
-    <para>
+       </para>
 
     <para>
         NixOS’s default <emphasis>display manager</emphasis> (the
```
