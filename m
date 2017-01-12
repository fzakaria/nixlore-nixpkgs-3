From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: fix a couple of unmatched parentheses
Date: Thu, 12 Jan 2017 21:06:01 +0000
Message-ID: <21841.patch.cb4ebb6749f1@nixpkgs.nixlore.dev>
In-Reply-To: <21841@nixpkgs.nixlore.dev>
References: <21841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21841/commits/cb4ebb6749f1256bb014afc3225b0542f5da32b6
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/functions.xml b/doc/functions.xml
index 70326936a570..f6a0a4352f63 100644
--- a/doc/functions.xml
+++ b/doc/functions.xml
@@ -35,7 +35,7 @@
     pkgs = import &lt;nixpkgs&gt; {};
     newpkgs = pkgs.overridePackages (self: super: {
       foo = super.foo.override { ... };
-    };
+    });
   in ...</programlisting>
     </para>
 
@@ -96,7 +96,7 @@
   })</programlisting>
       <programlisting>mypkg = pkgs.callPackage ./mypkg.nix {
     mydep = pkgs.mydep.override { ... };
-  })</programlisting>
+  }</programlisting>
     </para>
 
     <para>
