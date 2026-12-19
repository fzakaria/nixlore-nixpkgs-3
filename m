From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cogfly: 1.2.5 -> 1.3.1
Date: Sat, 19 Dec 2026 16:34:20 +0000
Message-ID: <604723.patch.0d5e4ff7394a@nixpkgs.nixlore.dev>
In-Reply-To: <604723@nixpkgs.nixlore.dev>
References: <604723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604723/commits/0d5e4ff7394a821a2611ee85de9059793e1e23b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b1e4ef941b9d589c3038d807ffda6d74c6a30ff6)
---
 pkgs/by-name/co/cogfly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cogfly/package.nix b/pkgs/by-name/co/cogfly/package.nix
index 4d8e17bbd04d..569c72ec872d 100644
--- a/pkgs/by-name/co/cogfly/package.nix
+++ b/pkgs/by-name/co/cogfly/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cogfly";
-  version = "1.2.5";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "Nix-main";
     repo = "Cogfly";
     tag = finalAttrs.version;
-    hash = "sha256-noOe0Jyb53swzloY7e1TWI6oYzOpQclrTU38/R5mvXk=";
+    hash = "sha256-NbDzTpIzRw0+x2ALaHh1kZ6FXvrp7xzHUMnOZPYx9/U=";
   };
 
   nativeBuildInputs = [
