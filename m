From: =?utf-8?q?Andres_N=C3=B6tzli?= <andres.noetzli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NixOS manual: Update link to list of AMIs
Date: Mon, 07 Nov 2016 19:28:29 +0000
Message-ID: <20239.patch.95b5e4c46a5b@nixpkgs.nixlore.dev>
In-Reply-To: <20239@nixpkgs.nixlore.dev>
References: <20239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20239/commits/95b5e4c46a5bc95b427aeacfe0f73ac228fbc309
X-GitHub-Login: 4tXJ7f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/obtaining.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/obtaining.xml b/nixos/doc/manual/installation/obtaining.xml
index f6e8b218e2b3..20a4838be880 100644
--- a/nixos/doc/manual/installation/obtaining.xml
+++ b/nixos/doc/manual/installation/obtaining.xml
@@ -32,7 +32,7 @@ running NixOS system through several other means:
   <listitem>
     <para>Using AMIs for Amazon’s EC2.  To find one for your region
     and instance type, please refer to the <link
-    xlink:href="https://github.com/NixOS/nixops/blob/master/nix/ec2-amis.nix">list
+    xlink:href="https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/ec2-amis.nix">list
     of most recent AMIs</link>.</para>
   </listitem>
   <listitem>
