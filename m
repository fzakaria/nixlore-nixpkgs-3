From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: give hint how to rebase on master
Date: Sat, 17 Sep 2016 12:05:37 +0000
Message-ID: <18695.patch.a9e7c6a7e598@nixpkgs.nixlore.dev>
In-Reply-To: <18695@nixpkgs.nixlore.dev>
References: <18695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18695/commits/a9e7c6a7e59884a66234e8adf6faf7e2aba45157
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/submitting-changes.xml | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)
 mode change 100644 => 100755 doc/submitting-changes.xml

diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
old mode 100644
new mode 100755
index 0b09dffbb2d3..05bc4bb9e647
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -178,8 +178,17 @@ Additional information.
 </listitem>
 
 <listitem>
-<para>Rebase you branch against current <command>master</command>.</para>
+<para>Rebase you branch against current <command>master</command>.
+
+<itemizedlist>
+<listitem>
+<para>Use <command>git rebase --onto master 0998212 'fix/pkg-name-update'</command> to only rebase the changes in your branche.
+Where <command>0998212</command> is the commit of your current installation and <command>fix/pkg-name-update</command> is the branch you have been working on.</para>
 </listitem>
+</itemizedlist>
+</para>
+</listitem>
+
 </itemizedlist>
 </section>
 
