From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] macdylibbundler: 1.0.4 -> 1.0.5
Date: Tue, 15 Dec 2026 20:08:11 +0000
Message-ID: <602932.patch.ac70a016de01@nixpkgs.nixlore.dev>
In-Reply-To: <602932@nixpkgs.nixlore.dev>
References: <602932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602932/commits/ac70a016de01a6987c31f7861935a49d9c349679
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215200811.sD88YSj0HMyUkDvQJ3_nTeOKOsG1gKldPf3E8vYq8iE@z>

Diff: https://github.com/auriamg/macdylibbundler/compare/1.0.4...1.0.5

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ma/macdylibbundler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/macdylibbundler/package.nix b/pkgs/by-name/ma/macdylibbundler/package.nix
index 803e13504c08..bfeaef9a6bbc 100644
--- a/pkgs/by-name/ma/macdylibbundler/package.nix
+++ b/pkgs/by-name/ma/macdylibbundler/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "macdylibbundler";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "auriamg";
     repo = "macdylibbundler";
     rev = version;
-    sha256 = "0j4ij48jf5izgymzxxaakf6vc50w9q0761yir6nfj1n6qlnrlidf";
+    hash = "sha256-bVNrgJlEHeF7XwOwg8DlOvSzn6m6dw9us8CSOJr/Ivc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
