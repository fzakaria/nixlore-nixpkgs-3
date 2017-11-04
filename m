From: "Michal 'BlessJah' Marzuchowski" <michal.marzuchowski@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix link to platforms.nix
Date: Sat, 04 Nov 2017 00:04:04 +0000
Message-ID: <31217.patch.397c97780540@nixpkgs.nixlore.dev>
In-Reply-To: <31217@nixpkgs.nixlore.dev>
References: <31217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31217/commits/397c97780540516c4f4a6e28393719b76b9e0d8a
X-GitHub-Login: BlessJah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/meta.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/meta.xml b/doc/meta.xml
index b1ffd0502b2b..ef46872d2b50 100644
--- a/doc/meta.xml
+++ b/doc/meta.xml
@@ -201,8 +201,8 @@ meta.platforms = stdenv.lib.platforms.linux;
 </programlisting>
 
     Attribute Set <varname>stdenv.lib.platforms</varname> in
-    <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/lib/platforms.nix">
-    <filename>nixpkgs/lib/platforms.nix</filename></link> defines various common
+    <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/lib/systems/platforms.nix">
+    <filename>nixpkgs/lib/systems/platforms.nix</filename></link> defines various common
     lists of platforms types.
     </para></listitem>
   </varlistentry>
