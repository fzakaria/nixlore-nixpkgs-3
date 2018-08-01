From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos manual: add missing closing tags
Date: Wed, 01 Aug 2018 18:15:16 +0000
Message-ID: <44311.patch.32d900ef2727@nixpkgs.nixlore.dev>
In-Reply-To: <44311@nixpkgs.nixlore.dev>
References: <44311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44311/commits/32d900ef272787256732e30e075ac58732334183
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1809.xml | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
index b80f30f01118..101f90e202c8 100644
--- a/nixos/doc/manual/release-notes/rl-1809.xml
+++ b/nixos/doc/manual/release-notes/rl-1809.xml
@@ -370,9 +370,12 @@ inherit (pkgs.nixos {
       <varname>s6-dns</varname>, <varname>s6-networking</varname>,
       <varname>s6-linux-utils</varname> and <varname>s6-portable-utils</varname> respectively.
     </para>
-  </listitem>
-  <listitem>
-    <para>The module option <option>nix.useSandbox</option> is now defaulted to <literal>true</literal>.
+   </listitem>
+   <listitem>
+    <para>
+     The module option <option>nix.useSandbox</option> is now defaulted to <literal>true</literal>.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
