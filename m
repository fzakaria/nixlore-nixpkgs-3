From: "Marco A L Barbosa" <malbarbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add malbarbo
Date: Mon, 09 Dec 2019 21:27:37 +0000
Message-ID: <75395.patch.b201f0dce09d@nixpkgs.nixlore.dev>
In-Reply-To: <75395@nixpkgs.nixlore.dev>
References: <75395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75395/commits/b201f0dce09d3a890e727c21b6ef4fc7daf4cbfb
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 6 ++++++
 pkgs/development/compilers/scryer-prolog/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index edf5901bf537..814c0776643e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6254,6 +6254,12 @@
     githubId = 34393802;
     name = "Malte Voos";
   };
+  malbarbo = {
+    email = "malbarbo@gmail.com";
+    github = "malbarbo";
+    githubId = 1678126;
+    name = "Marco A L Barbosa";
+  };
   malyn = {
     email = "malyn@strangeGizmo.com";
     github = "malyn";
diff --git a/pkgs/development/compilers/scryer-prolog/default.nix b/pkgs/development/compilers/scryer-prolog/default.nix
index 705e76a463fb..534379bcacfc 100644
--- a/pkgs/development/compilers/scryer-prolog/default.nix
+++ b/pkgs/development/compilers/scryer-prolog/default.nix
@@ -31,5 +31,6 @@ rustPlatform.buildRustPackage rec {
     description = "A modern Prolog implementation written mostly in Rust.";
     homepage = "https://github.com/mthom/scryer-prolog";
     license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ malbarbo ];
   };
 }
