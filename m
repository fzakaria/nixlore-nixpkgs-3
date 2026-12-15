From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minizinc-ide: 2.11.0 -> 2.11.1
Date: Tue, 15 Dec 2026 11:42:50 +0000
Message-ID: <602737.patch.89fc9fd87dd8@nixpkgs.nixlore.dev>
In-Reply-To: <602737@nixpkgs.nixlore.dev>
References: <602737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602737/commits/89fc9fd87dd80b7487e70c9d990901ed9c97a095
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minizinc-ide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minizinc-ide/package.nix b/pkgs/by-name/mi/minizinc-ide/package.nix
index 2add0afdcf55..9b51a46ab92a 100644
--- a/pkgs/by-name/mi/minizinc-ide/package.nix
+++ b/pkgs/by-name/mi/minizinc-ide/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "minizinc-ide";
-  version = "2.11.0";
+  version = "2.11.1";
 
   src = fetchFromGitHub {
     owner = "MiniZinc";
     repo = "MiniZincIDE";
     rev = finalAttrs.version;
-    hash = "sha256-gsP+zXOAlM8nllT+xfJzE0fvQnf/ZaQ4j3vuNStiH88=";
+    hash = "sha256-b8Xz6r8NnZi2I+gVoFEsMhovsJqMr6ECZTHnvMegUjU=";
     fetchSubmodules = true;
   };
 
