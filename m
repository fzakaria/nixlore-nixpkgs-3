From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-jawiki: 0-unstable-2026-11-03 -> 0-unstable-2026-12-10
Date: Mon, 14 Dec 2026 13:53:22 +0000
Message-ID: <602331.patch.82252c37ab62@nixpkgs.nixlore.dev>
In-Reply-To: <602331@nixpkgs.nixlore.dev>
References: <602331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602331/commits/82252c37ab626676f127701ac6d77182d2930224
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix b/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
index cd8e072ba11b..e469a79434ba 100644
--- a/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-jawiki/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-jawiki";
-  version = "0-unstable-2026-11-03";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-jawiki";
-    rev = "cd3c637e2e41042da3d66e6268891d619eb8951f";
-    hash = "sha256-q9S7K1rcy1qvJ3VRLt7To79eb/xzbUjNrbpbnBmTMmc=";
+    rev = "365cfde5ccc60a9fd980a15d83d30572f4839e4b";
+    hash = "sha256-b1p96dcORM7h1bKa0T+G8eTturVtkbny+8wf+3FmVp4=";
   };
 
   installPhase = ''
