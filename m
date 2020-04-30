From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! nixos/doc/releases: update the docs as promised
Date: Thu, 30 Apr 2020 00:36:58 +0000
Message-ID: <86368.patch.3b3c648aa768@nixpkgs.nixlore.dev>
In-Reply-To: <86368@nixpkgs.nixlore.dev>
References: <86368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86368/commits/3b3c648aa7684925e7373012fd1f0fda54ef057a
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/releases.xml | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
index 7932420e71b1..e2634db20434 100755
--- a/nixos/doc/manual/development/releases.xml
+++ b/nixos/doc/manual/development/releases.xml
@@ -45,7 +45,7 @@
    </orderedlist>
 
 <programlisting>
-# git checkout -b release-19.09
+git checkout -b release-19.09
 </programlisting>
 
    <orderedlist>
@@ -82,7 +82,7 @@ git rev-list --count release-19.09
       </listitem>
      </itemizedlist>
 <programlisting>
-git diff release-19.03..release-19.09 nixos/modules/module-list.nix| grep ^+
+git diff release-19.03..release-19.09 nixos/modules/module-list.nix | grep ^+
 </programlisting>
      <itemizedlist>
       <listitem>
@@ -100,8 +100,8 @@ git diff release-19.03..release-19.09 nixos/modules/module-list.nix| grep ^+
    </orderedlist>
 
 <programlisting>
-# git tag --annotate --message="Release 19.09-beta" 19.09-beta
-# git push upstream 19.09-beta
+git tag --annotate --message="Release 19.09-beta" 19.09-beta
+git push upstream 19.09-beta
 </programlisting>
 
    <orderedlist>
@@ -113,7 +113,7 @@ git diff release-19.03..release-19.09 nixos/modules/module-list.nix| grep ^+
    </orderedlist>
 
 <programlisting>
-# echo -n "20.03" > .version
+echo -n "20.03" > .version
 </programlisting>
 
    <orderedlist>
@@ -211,8 +211,8 @@ git diff release-19.03..release-19.09 nixos/modules/module-list.nix| grep ^+
    </orderedlist>
 
 <programlisting>
-# git tag --annotate --message="Release 19.09" 19.09
-# git push upstream 19.09
+git tag --annotate --message="Release 19.09" 19.09
+git push upstream 19.09
 </programlisting>
 
    <orderedlist>
@@ -273,7 +273,7 @@ git diff release-19.03..release-19.09 nixos/modules/module-list.nix| grep ^+
    </itemizedlist>
 
 <programlisting>
-git shortlog -sn release-19.03..release-19.09
+git shortlog --summary --numbered release-19.03..release-19.09
 </programlisting>
 
    <para>
