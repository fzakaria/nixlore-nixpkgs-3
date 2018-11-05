From: "Jan Path" <jan@jpath.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: Remove redundancy
Date: Mon, 05 Nov 2018 19:18:05 +0000
Message-ID: <49798.patch.1b111df290f9@nixpkgs.nixlore.dev>
In-Reply-To: <49798@nixpkgs.nixlore.dev>
References: <49798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49798/commits/1b111df290f9c5a0466c10f0c5a7b188960085d2
X-GitHub-Login: juliapath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/quick-start.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/quick-start.xml b/doc/quick-start.xml
index b9e6d789404a..8dd673ed2733 100644
--- a/doc/quick-start.xml
+++ b/doc/quick-start.xml
@@ -147,8 +147,8 @@ $ git add pkgs/development/libraries/libfoo/default.nix</screen>
       </listitem>
       <listitem>
        <para>
-        You can use <command>nix-prefetch-url</command> (or similar
-        nix-prefetch-git, etc) <replaceable>url</replaceable> to get the
+        You can use <command>nix-prefetch-url</command>
+        <replaceable>url</replaceable> to get the
         SHA-256 hash of source distributions. There are similar commands as
         <command>nix-prefetch-git</command> and
         <command>nix-prefetch-hg</command> available in
