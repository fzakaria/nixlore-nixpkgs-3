From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_doc/contributing:_mention_the_word_=E2=80=9Cbackpor?= =?utf-8?q?ting=E2=80=9D_for_grep-ability?=
Date: Fri, 15 Nov 2019 14:08:19 +0000
Message-ID: <73459.patch.85c2bb37816d@nixpkgs.nixlore.dev>
In-Reply-To: <73459@nixpkgs.nixlore.dev>
References: <73459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73459/commits/85c2bb37816dd79724a27ce7b97647a2ebf21ec0
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a contributor wants to know how to do this ominous “backporting”
everybody is talking about, a grep should be enough to find it.
---
 doc/contributing/submitting-changes.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/contributing/submitting-changes.xml b/doc/contributing/submitting-changes.xml
index 6a8b4e0b249e..950e1ea974a0 100644
--- a/doc/contributing/submitting-changes.xml
+++ b/doc/contributing/submitting-changes.xml
@@ -441,7 +441,7 @@ Additional information.
    <itemizedlist>
     <listitem>
      <para>
-      If you're cherry-picking a commit to a stable release branch, always use <command>git cherry-pick -xe</command> and ensure the message contains a clear description about why this needs to be included in the stable branch.
+      If you're cherry-picking a commit to a stable release branch (“backporting”), always use <command>git cherry-pick -xe</command> and ensure the message contains a clear description about why this needs to be included in the stable branch.
      </para>
      <para>
       An example of a cherry-picked commit would look like this:
