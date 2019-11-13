From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos doc: clarify role of boot.debug1devices
Date: Wed, 13 Nov 2019 15:36:00 +0000
Message-ID: <73350.patch.3202f6446566@nixpkgs.nixlore.dev>
In-Reply-To: <73350@nixpkgs.nixlore.dev>
References: <73350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73350/commits/3202f6446566ad4aa812c2fe25c84cec13609d7c
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 nixos/doc/manual/administration/boot-problems.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/administration/boot-problems.xml b/nixos/doc/manual/administration/boot-problems.xml
index abde448fcba7..5fa0b29e6d62 100644
--- a/nixos/doc/manual/administration/boot-problems.xml
+++ b/nixos/doc/manual/administration/boot-problems.xml
@@ -44,7 +44,7 @@
     </term>
     <listitem>
      <para>
-      Like <literal>boot.debug1</literal>, but with some more devices loaded.
+      Like <literal>boot.debug1</literal>, but runs stage1 until kernel modules are loaded and device nodes are created.
       This may help with e.g. making the keyboard work.
      </para>
     </listitem>
