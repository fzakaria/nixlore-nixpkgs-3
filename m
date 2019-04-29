From: "Stanislas" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] Update pkgs/applications/editors/vscode/vscode.nix
Date: Mon, 29 Apr 2019 13:44:34 +0000
Message-ID: <60423.patch.c549f3c89d51@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423/commits/c549f3c89d51152573b8f7c5709353d2dfd72b23
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/applications/editors/vscode/vscode.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index c89dfac1dc14..4300abf626c3 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -52,4 +52,4 @@ in
       maintainers = with maintainers; [ eadwu synthetica ];
       platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
     };
-  })
+  }
