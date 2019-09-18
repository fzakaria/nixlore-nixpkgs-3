From: "Benjamin Asbach" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: replaced outdated config reference `build-use-sandbox` with `sandbox`
Date: Wed, 18 Sep 2019 22:28:48 +0000
Message-ID: <69056.patch.f343b11914c7@nixpkgs.nixlore.dev>
In-Reply-To: <69056@nixpkgs.nixlore.dev>
References: <69056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69056/commits/f343b11914c73fb44b4a4cc543fdcf96f8306456
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/submitting-changes.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
index 9c98abbe87ad..2c7defb81749 100644
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -244,7 +244,7 @@ Additional information.
 
    <para>
     When sandbox builds are enabled, Nix will setup an isolated environment for each build process. It is used to remove further hidden dependencies set by the build environment to improve reproducibility. This includes access to the network during the build outside of <function>fetch*</function> functions and files outside the Nix store. Depending on the operating system access to other resources are blocked as well (ex. inter process communication is isolated on Linux); see <link
-      xlink:href="https://nixos.org/nix/manual/#description-45">build-use-sandbox</link> in Nix manual for details.
+      xlink:href="https://nixos.org/nix/manual/#conf-sandbox">sandbox</link> in Nix manual for details.
    </para>
 
    <para>
@@ -265,7 +265,7 @@ Additional information.
      <listitem>
       <para>
        <emphasis role="bold">Globally enable sandboxing on non-NixOS platforms</emphasis>: add the following to: <filename>/etc/nix/nix.conf</filename>
-<screen>build-use-sandbox = true</screen>
+<screen>sandbox = true</screen>
       </para>
      </listitem>
     </itemizedlist>
