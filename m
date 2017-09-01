From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] documentation: use modern Firefox version in example
Date: Fri, 01 Sep 2017 17:57:18 +0000
Message-ID: <28862.patch.b6a1e439e14b@nixpkgs.nixlore.dev>
In-Reply-To: <28862@nixpkgs.nixlore.dev>
References: <28862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28862/commits/b6a1e439e14b50874b5bc42207ed666862771eee
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CONTRIBUTING.md    | 2 +-
 doc/submitting-changes.xml | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/CONTRIBUTING.md b/.github/CONTRIBUTING.md
index b77ca7eefb9f..f7fac647f412 100644
--- a/.github/CONTRIBUTING.md
+++ b/.github/CONTRIBUTING.md
@@ -23,7 +23,7 @@ under the terms of [COPYING](../COPYING), which is an MIT-like license.
   Examples:
 
   * nginx: init at 2.0.1
-  * firefox: 3.0 -> 3.1.1
+  * firefox: 54.0.1 -> 55.0
   * nixos/hydra: add bazBaz option
   
     Dual baz behavior is needed to do foo.
diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
index c8742a083c39..342941a442a7 100644
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -78,7 +78,7 @@ Additional information.
 
 <listitem>
 <para>
-<command>firefox: 3.0 -> 3.1.1</command>
+<command>firefox: 54.0.1 -> 55.0</command>
 </para>
 </listitem>
 
