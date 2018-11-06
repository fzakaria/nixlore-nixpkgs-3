From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] Update nixos/doc/manual/configuration/profiles/demo.xml
Date: Tue, 06 Nov 2018 12:10:42 +0000
Message-ID: <49821.patch.6be1696c804d@nixpkgs.nixlore.dev>
In-Reply-To: <49821@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821/commits/6be1696c804dffee72b11a2038f34cb933046aba
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: DIzFer <david@izquierdofernandez.com>
---
 nixos/doc/manual/configuration/profiles/demo.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/profiles/demo.xml b/nixos/doc/manual/configuration/profiles/demo.xml
index 5bae83f17a55..98829e4696df 100644
--- a/nixos/doc/manual/configuration/profiles/demo.xml
+++ b/nixos/doc/manual/configuration/profiles/demo.xml
@@ -6,7 +6,7 @@
          xml:id="sec-profile-demo">
  <title>Demo</title>
  <para>
-  This profile just enables a "demo" user, with password "demo", uid 1000, wheel
+  This profile just enables a <systemitem class="username">demo</systemitem> user, with password <literal>demo</literal>, uid <literal>1000</literal>, <systemitem class="groupname">wheel</systemitem>
   group and <link linkend="opt-services.xserver.displayManager.sddm.autoLogin">
    autologin in the SDDM display manager</link>.
  </para>
