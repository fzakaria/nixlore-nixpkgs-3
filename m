From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] doc: Add a note about using git cherry-pick -x.
Date: Thu, 10 Dec 2015 18:32:53 +0000
Message-ID: <11609.patch.ae5c6afef623@nixpkgs.nixlore.dev>
In-Reply-To: <11609@nixpkgs.nixlore.dev>
References: <11609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11609/commits/ae5c6afef6235adaa4c720ebbd47214d4c7b38fc
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another suggestion by @edolstra. Most of the people already did this
when cherry-picking to stable, but with this note it's now official :-)

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 doc/submitting-changes.xml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
index c2ddce9bfb9e..e130aade455f 100644
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -278,9 +278,9 @@ Additional information.
 </listitem>
 
 <listitem>
-<para>If you're cherry-picking and/or commit to a stable release branch, add a
-      clear description about the reason this needs to be included in the
-      release branch.
+<para>If you're cherry-picking and/or commit to a stable release branch always
+       use <command>git cherry-pick -x</command> add a clear description about
+       the reason why this needs to be included in the release branch.
 </para>
 <para>An example of a cherry-picked commit would look like this:</para>
 <screen>
