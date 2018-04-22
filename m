From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] predictable interface names: shorten release notes entry
Date: Sun, 22 Apr 2018 09:26:53 +0000
Message-ID: <39329.patch.f1979dc07578@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329/commits/f1979dc075784281087b86e4d5a093a7e50a7828
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1809.xml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
index 44ba9a3e80f8..c977aa389695 100644
--- a/nixos/doc/manual/release-notes/rl-1809.xml
+++ b/nixos/doc/manual/release-notes/rl-1809.xml
@@ -209,8 +209,9 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
     <itemizedlist>
      <listitem>
       <para>
-        If predictable interface names are enabled (<literal>networking.usePredictableInterfaceNames = true </literal>), interfaces are already renamed in Stage 1 (initrd).
-        <emphasis role="strong">This may break existing configurations that require networking in Stage 1 (initrd) to boot. In the worst case, your system may become unbootable.</emphasis> Before updating <literal>stateVersion</literal> to 18.09 or higher, make sure your configuration is not affected.
+        If predictable interface names are enabled (<literal>networking.usePredictableInterfaceNames = true </literal>),
+        interfaces are already renamed in Stage 1 (initrd). <emphasis role="strong">This may break existing configurations
+        that require networking in Stage 1 (initrd) to boot. In the worst case, your system may become unbootable.</emphasis>
       </para>
      </listitem>
     </itemizedlist>
