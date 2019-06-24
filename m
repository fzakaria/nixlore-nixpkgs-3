From: =?utf-8?q?L=C3=A9o_Gaspard?= <github@leo.gaspard.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/doc/manual/development/releases.xml
Date: Mon, 24 Jun 2019 15:17:01 +0000
Message-ID: <63735.patch.6a2abeb6b41c@nixpkgs.nixlore.dev>
In-Reply-To: <63735@nixpkgs.nixlore.dev>
References: <63735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63735/commits/6a2abeb6b41c43f31689b593e82a640a6956a88f
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Alyssa Ross <hi@alyssa.is>
---
 nixos/doc/manual/development/releases.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
index b8f867925cb1..3cb16d33cd48 100755
--- a/nixos/doc/manual/development/releases.xml
+++ b/nixos/doc/manual/development/releases.xml
@@ -100,7 +100,7 @@
     </listitem>
     <listitem>
      <para>
-      Remove software that we know we will not be able to support,
+      Remove attributes that we know we will not be able to support,
       especially if there is a stable alternative. E.g. Check that our
       Linux kernels'
       <link xlink:href="https://www.kernel.org/category/releases.html">
