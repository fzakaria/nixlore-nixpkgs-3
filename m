From: "laMudri" <lamudri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release-notes: remove ibus-table config change note [revert]
Date: Fri, 15 Mar 2019 23:38:53 +0000
Message-ID: <57732.patch.e5b47f9f0f1c@nixpkgs.nixlore.dev>
In-Reply-To: <57732@nixpkgs.nixlore.dev>
References: <57732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57732/commits/e5b47f9f0f1c64097d1ddca5682c6837ec0e86dc
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 7c94f6e9473e..f2d0cb0613e3 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -478,14 +478,6 @@
      notes</link> for more information.
     </para>
    </listitem>
-   <listitem>
-    <para>
-     The ibus-table input method has had a change in config format, which
-     causes all previous settings to be lost. See
-     <link xlink:href="https://github.com/mike-fabian/ibus-table/commit/f9195f877c5212fef0dfa446acb328c45ba5852b">this
-     commit message</link> for details.
-    </para>
-   </listitem>
    <listitem>
     <para>
      NixOS module system type <literal>types.optionSet</literal> and
