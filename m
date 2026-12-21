From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] folder-color-switcher: 1.7.3 -> 1.7.4
Date: Mon, 21 Dec 2026 21:34:28 +0000
Message-ID: <605724.patch.808953272383@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/808953272383c5dd30d3eba28ba7450be915c5a3
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/folder-color-switcher/compare/22cbc6745fe2ade342475d7a0c29a75c7760e8ef...d3219475479a90ff637477a0af43f8c5a66f9cfc
---
 pkgs/by-name/fo/folder-color-switcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/folder-color-switcher/package.nix b/pkgs/by-name/fo/folder-color-switcher/package.nix
index b6d8e695f31f..fcb558c107d1 100644
--- a/pkgs/by-name/fo/folder-color-switcher/package.nix
+++ b/pkgs/by-name/fo/folder-color-switcher/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation {
   pname = "folder-color-switcher";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "folder-color-switcher";
     # They don't really do tags, this is just a named commit.
-    rev = "22cbc6745fe2ade342475d7a0c29a75c7760e8ef";
-    hash = "sha256-BZL2WtR9yXa9hBKWGOWZVc1s2qDmlQQuvGjBfLyGNYU=";
+    rev = "d3219475479a90ff637477a0af43f8c5a66f9cfc";
+    hash = "sha256-DZ0NTs3q44b/+0z3g/L7FchsCwF/c8QLzvoOFkQOpXo=";
   };
 
   nativeBuildInputs = [
