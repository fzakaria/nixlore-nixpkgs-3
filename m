From: "David Terry" <david.terry@native-instruments.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode: formating
Date: Sat, 10 Dec 2016 01:12:04 +0000
Message-ID: <21033.patch.35fd4dfe2884@nixpkgs.nixlore.dev>
In-Reply-To: <21033@nixpkgs.nixlore.dev>
References: <21033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21033/commits/35fd4dfe288455c12ddd10309c869c266c719d9e
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
index 1e8429874501..f125e8d4d5d9 100644
--- a/pkgs/applications/editors/vscode/default.nix
+++ b/pkgs/applications/editors/vscode/default.nix
@@ -16,7 +16,6 @@ let
         urlBase + "code-stable-code_${version}-1479767514_i386.tar.gz"
       else if stdenv.system == "x86_64-linux" then
         urlBase + "code-stable-code_${version}-1479766213_amd64.tar.gz"
-
       else if stdenv.system == "x86_64-darwin" then
         urlBase + "VSCode-darwin-stable.zip"
       else throw "Unsupported system: ${stdenv.system}";
