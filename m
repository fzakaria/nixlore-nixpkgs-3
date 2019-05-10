From: "ua74e3dqka" <40042054+ua74e3dqka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extension ms-python.python: 2018.12.1 -> 2019.4.12954
Date: Fri, 10 May 2019 13:50:27 +0000
Message-ID: <61235.patch.f424ef6a9e8f@nixpkgs.nixlore.dev>
In-Reply-To: <61235@nixpkgs.nixlore.dev>
References: <61235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61235/commits/f424ef6a9e8fef9174ac9c33c4a25f68e0e19008
X-GitHub-Login: mi-skam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
index 65130da9095b..9d668abb72ba 100644
--- a/pkgs/misc/vscode-extensions/python/default.nix
+++ b/pkgs/misc/vscode-extensions/python/default.nix
@@ -20,8 +20,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "python";
     publisher = "ms-python";
-    version = "2018.12.1";
-    sha256 = "1cf3yll2hfililcwq6avscgi35caccv8m8fdsvzqdfrggn5h41h4";
+    version = "2019.4.12954";
+    sha256 = "5bf43acad3ca527cdbe076f38fb5d243c265133880c7ec6b89a656e15c9509c5";
   };
 
   postPatch = ''
