From: "Stanislas" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] Update pkgs/applications/editors/vscode/vscode.nix
Date: Mon, 29 Apr 2019 13:44:32 +0000
Message-ID: <60423.patch.8d72509a934b@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423/commits/8d72509a934bb237442065b06cae086ee99909ab
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/applications/editors/vscode/vscode.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 49ece3759059..280760c95acd 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -17,7 +17,7 @@ let
     "x86_64-darwin" = "00fg106rggsbng90k1jjp1c6nmnwni5s0fgmbz6k45shfa3iqamc";
   }.${system};
 in
-  callPackage ./generic.nix (args // rec {
+  callPackage ./generic.nix rec {
 
     version = "1.33.1";
     pname = "vscode";
