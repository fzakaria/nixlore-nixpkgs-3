From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] typos
Date: Fri, 18 Dec 2015 08:20:34 +0000
Message-ID: <11804.patch.5af517518e37@nixpkgs.nixlore.dev>
In-Reply-To: <11804@nixpkgs.nixlore.dev>
References: <11804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11804/commits/5af517518e37e897cc22b0e7505f1d530bcf07b8
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aca373c6b21afee58f436a25513957d360c60243)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 nixos/doc/manual/release-notes/rl-1509.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1509.xml b/nixos/doc/manual/release-notes/rl-1509.xml
index 0ea435c86968..3a4a2f78545b 100644
--- a/nixos/doc/manual/release-notes/rl-1509.xml
+++ b/nixos/doc/manual/release-notes/rl-1509.xml
@@ -349,13 +349,13 @@ nix-env -f &quot;&lt;nixpkgs&gt;&quot; -iA haskellPackages.pandoc
 
 <listitem>
   <para>
-    Any use of module argument such as <varname>pkgs</varname> to access
+    Any use of module arguments such as <varname>pkgs</varname> to access
     library functions, or to define <literal>imports</literal> attributes
     will now lead to an infinite loop at the time of the evaluation.
   </para>
 
   <para>
-    In case of infinite loop, use the <command>--show-trace</command>
+    In case of an infinite loop, use the <command>--show-trace</command>
     command line argument and read the line just above the error message.
 
 <screen>
