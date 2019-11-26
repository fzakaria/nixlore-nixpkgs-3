From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rl-2003: Fix typo
Date: Tue, 26 Nov 2019 16:09:03 +0000
Message-ID: <74275.patch.86223aade73c@nixpkgs.nixlore.dev>
In-Reply-To: <74275@nixpkgs.nixlore.dev>
References: <74275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74275/commits/86223aade73cccfcdeda209b29dda7719ba9bef2
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a typo introduced in a06529b7adb which prevents the manual from building.
---
 nixos/doc/manual/release-notes/rl-2003.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
index 26311e434056..6f88a2f571e2 100644
--- a/nixos/doc/manual/release-notes/rl-2003.xml
+++ b/nixos/doc/manual/release-notes/rl-2003.xml
@@ -188,7 +188,7 @@
    </listitem>
    <listitem>
     <para>
-      Going forward, <literal>~/bin/<literal> in the users home directory will no longer be in <literal>PATH</literal> by default.
+      Going forward, <literal>~/bin</literal> in the users home directory will no longer be in <literal>PATH</literal> by default.
       If you depend on this you should set the option <literal>environment.homeBinInPath</literal> to <literal>true</literal>.
       The aforementioned option was added this release.
     </para>
