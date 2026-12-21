From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] pantheon.pantheon-wayland: 1.1.0 -> 9.0.0
Date: Mon, 21 Dec 2026 21:34:45 +0000
Message-ID: <605724.patch.928bee21ec19@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/928bee21ec19c0a30b7cad286afe1172b4144a4d
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/pantheon-wayland/compare/1.1.0...9.0.0
---
 pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix b/pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix
index bf137967e14d..022e845d1c2f 100644
--- a/pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix
+++ b/pkgs/desktops/pantheon/libraries/pantheon-wayland/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pantheon-wayland";
-  version = "1.1.0";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "pantheon-wayland";
     rev = finalAttrs.version;
-    hash = "sha256-Wfulo/fXsb51ShT7E2wTg56TULAK1chB59L/ggGh2EY=";
+    hash = "sha256-Cu88vfFHigV/FjvSxbyk1YNa+qQYwWbIJ+JQ7Hq+wbg=";
   };
 
   outputs = [
