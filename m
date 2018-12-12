From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vscode-extensions.Nix: fix description
Date: Wed, 12 Dec 2018 19:59:44 +0000
Message-ID: <51921.patch.6de60dd84334@nixpkgs.nixlore.dev>
In-Reply-To: <51921@nixpkgs.nixlore.dev>
References: <51921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51921/commits/6de60dd84334f30d09d8d729d8ed19b30b3956af
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/nix/default.nix b/pkgs/misc/vscode-extensions/nix/default.nix
index 49e5338549d6..98bd3a666a03 100644
--- a/pkgs/misc/vscode-extensions/nix/default.nix
+++ b/pkgs/misc/vscode-extensions/nix/default.nix
@@ -12,7 +12,7 @@ in
     };
     meta = with stdenv.lib; {
       description = ''
-        Pull Request Provider for GitHub
+        Nix language support for Visual Studio Code.
       '';
       license = licenses.mit;
       maintainers = with maintainers; [
