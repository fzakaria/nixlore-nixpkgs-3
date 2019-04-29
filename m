From: "angristan" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] Fix indentation
Date: Mon, 29 Apr 2019 13:44:30 +0000
Message-ID: <60423.patch.e1382f4ffe5e@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423/commits/e1382f4ffe5e429dc1efc6ebd13ee021350cac07
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 4c28a1f06b41..49ece3759059 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -32,7 +32,7 @@ in
       inherit sha256;
     };
 
-  sourceRoot = "";
+    sourceRoot = "";
 
     meta = with stdenv.lib; {
       description = ''
