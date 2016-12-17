From: "Nicolas B. Pierron" <nicolas.b.pierron@nbp.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] Fix release-notes compilation.
Date: Sat, 17 Dec 2016 19:42:39 +0000
Message-ID: <21243.patch.97e75f258783@nixpkgs.nixlore.dev>
In-Reply-To: <21243@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243/commits/97e75f2587837a9298d19da5c38b3baafa4fe680
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1703.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
index 099fb05c8b42..0879417d7c89 100644
--- a/nixos/doc/manual/release-notes/rl-1703.xml
+++ b/nixos/doc/manual/release-notes/rl-1703.xml
@@ -108,7 +108,7 @@ following incompatible changes:</para>
 
 <programlisting>
   let
-    pkgs = import &lt;nixpkgs&gt {};
+    pkgs = import &lt;nixpkgs&gt; {};
   in
     pkgs.overridePackages (self: super: ...)
 </programlisting>
@@ -117,7 +117,7 @@ following incompatible changes:</para>
 
 <programlisting>
   let
-    pkgs = import &lt;nixpkgs&gt {}; in
+    pkgs = import &lt;nixpkgs&gt; {}; in
   in
     import pkgs.path { overlays = [(self: super: ...)] }
 </programlisting>
