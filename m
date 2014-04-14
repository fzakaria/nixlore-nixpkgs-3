From: "Ramakrishnan Muthukrishnan" <vu3rdd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: meta.xml -- fix a typo
Date: Mon, 14 Apr 2014 06:00:37 +0000
Message-ID: <2249.patch.13137dbb460c@nixpkgs.nixlore.dev>
In-Reply-To: <2249@nixpkgs.nixlore.dev>
References: <2249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2249/commits/13137dbb460c14e4ecfd77e2d6ac5149a6bd90ba
X-GitHub-Login: vu3rdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/meta.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/meta.xml b/doc/meta.xml
index 00e9b8ac67a1..6c8e458509a7 100644
--- a/doc/meta.xml
+++ b/doc/meta.xml
@@ -164,7 +164,7 @@ meta.hydraPlatforms = [];
     <listitem><para>If set to <literal>true</literal>, the package is
     marked as “broken”, meaning that it won’t show up in
     <literal>nix-env -qa</literal>, and cannot be built or installed.
-    Sush packages should be removed from Nixpkgs eventually unless
+    Such packages should be removed from Nixpkgs eventually unless
     they are fixed.</para></listitem>
   </varlistentry>
 
