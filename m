From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Replace google groups reference with Discourse Patch category
Date: Sat, 17 Aug 2019 06:17:03 +0000
Message-ID: <66744.patch.656f7cdb511a@nixpkgs.nixlore.dev>
In-Reply-To: <66744@nixpkgs.nixlore.dev>
References: <66744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66744/commits/656f7cdb511a20134c0a342545e1cec052e7021f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/quick-start.xml | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/doc/quick-start.xml b/doc/quick-start.xml
index 4f0952896e45..292d66864a4c 100644
--- a/doc/quick-start.xml
+++ b/doc/quick-start.xml
@@ -210,8 +210,12 @@
    </listitem>
    <listitem>
     <para>
-     Optionally commit the new package and open a pull request, or send a patch
-     to <literal>https://groups.google.com/forum/#!forum/nix-devel</literal>.
+     Optionally commit the new package and open a pull request <link
+     xlink:href="https://github.com/NixOS/nixpkgs/pulls">to nixpkgs</link>, or
+     use <link
+     xlink:href="https://discourse.nixos.org/t/about-the-patches-category/477">
+     the Patches category</link> on Discourse for sending a patch without a
+     GitHub account.
     </para>
    </listitem>
   </orderedlist>
