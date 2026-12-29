From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leaf-markdown-viewer: 1.29.1 -> 1.29.4
Date: Tue, 29 Dec 2026 13:32:03 +0000
Message-ID: <608928.patch.821d6e417d74@nixpkgs.nixlore.dev>
In-Reply-To: <608928@nixpkgs.nixlore.dev>
References: <608928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608928/commits/821d6e417d745ff2db26afd793bdacd9fe0d8868
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leaf-markdown-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leaf-markdown-viewer/package.nix b/pkgs/by-name/le/leaf-markdown-viewer/package.nix
index 5891f950e351..24946b71aa73 100644
--- a/pkgs/by-name/le/leaf-markdown-viewer/package.nix
+++ b/pkgs/by-name/le/leaf-markdown-viewer/package.nix
@@ -11,18 +11,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "leaf-markdown-viewer";
-  version = "1.29.1";
+  version = "1.29.4";
 
   src = fetchFromGitHub {
     owner = "RivoLink";
     repo = "leaf";
     tag = finalAttrs.version;
-    hash = "sha256-+J8c6aoM2GqZMJe2XUiY4A6T1qqw1s1+kVMhdHKSt8o=";
+    hash = "sha256-u9QtowcbomXkMC0+Pem6RIh/xTrz7KhHK6Yi7tTkpH4=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-pbzCRd6BoImGL2DXInGRiiobk1CnMEmmeH1tetzNLnQ=";
+  cargoHash = "sha256-DhbpkVMH0hx93M+CYQG41oD3XeiBsNGLxKsPXAmveT0=";
 
   nativeBuildInputs = [
     pkg-config
