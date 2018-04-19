From: "Thor Erik" <thorerik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update license for VSCode
Date: Thu, 19 Apr 2018 10:43:48 +0000
Message-ID: <39148.patch.ab727b08618e@nixpkgs.nixlore.dev>
In-Reply-To: <39148@nixpkgs.nixlore.dev>
References: <39148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39148/commits/ab727b08618ecf6cc5df95fa4afce3136d02b17d
X-GitHub-Login: aidabeorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Visual Studio Code is Licensed under MIT, and is hence not unfree
---
 pkgs/applications/editors/vscode/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
index a8b38012a131..fbc5aa180b77 100644
--- a/pkgs/applications/editors/vscode/default.nix
+++ b/pkgs/applications/editors/vscode/default.nix
@@ -98,7 +98,7 @@ in
       '';
       homepage = http://code.visualstudio.com/;
       downloadPage = https://code.visualstudio.com/Updates;
-      license = licenses.unfree;
+      license = licenses.mit;
       platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
     };
   }
