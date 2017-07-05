From: "nonsequitur" <cornelius.mika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Release notes: Fix syntax in code sample
Date: Wed, 05 Jul 2017 11:15:35 +0000
Message-ID: <27141.patch.47054fa06f98@nixpkgs.nixlore.dev>
In-Reply-To: <27141@nixpkgs.nixlore.dev>
References: <27141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27141/commits/47054fa06f98232b01c54d8960a7d8c71f73cdf6
X-GitHub-Login: nonsequitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1703.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
index 28c573e6d231..6147b9830137 100644
--- a/nixos/doc/manual/release-notes/rl-1703.xml
+++ b/nixos/doc/manual/release-notes/rl-1703.xml
@@ -315,7 +315,7 @@ following incompatible changes:</para>
   let
     pkgs = import &lt;nixpkgs&gt; {};
   in
-    import pkgs.path { overlays = [(self: super: ...)] }
+    import pkgs.path { overlays = [(self: super: ...)]; }
 </programlisting>
 
     </para>
