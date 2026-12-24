From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeql: 2.27.4 -> 2.27.7
Date: Thu, 24 Dec 2026 20:16:04 +0000
Message-ID: <607017.patch.b625f2ea1c44@nixpkgs.nixlore.dev>
In-Reply-To: <607017@nixpkgs.nixlore.dev>
References: <607017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607017/commits/b625f2ea1c442d976c3f9e8998bf286ea9591d5a
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codeql/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codeql/package.nix b/pkgs/by-name/co/codeql/package.nix
index 8775d38a53c6..d8a7ad2f2b67 100644
--- a/pkgs/by-name/co/codeql/package.nix
+++ b/pkgs/by-name/co/codeql/package.nix
@@ -25,7 +25,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "codeql";
-  version = "2.27.4";
+  version = "2.27.7";
 
   dontConfigure = true;
   dontBuild = true;
@@ -35,8 +35,8 @@ stdenv.mkDerivation rec {
     url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql-${platform}.zip";
     hash =
       {
-        x86_64-linux = "sha256-gDEusgeeuKGEYcJkgZOzQKJvlGohnhAY2loguWxOwrU=";
-        aarch64-linux = "sha256-skJmDV8dLXZiZUwp2aMfxnOel/BeuCRWYWnybuJqg5g=";
+        x86_64-linux = "sha256-Fo1ylnIzMPFziehHob8JlaMoinuiIT0CU0ig0PtC0IE=";
+        aarch64-linux = "sha256-0hPcW+69u+y4vyGJJ8hyp5YX1jrFCGH50bBsDGQQAec=";
       }
       .${stdenv.hostPlatform.system};
   };
