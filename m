From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cogfly: 1.2.5 -> 1.3.1
Date: Sat, 19 Dec 2026 14:12:53 +0000
Message-ID: <604671.patch.b1e4ef941b9d@nixpkgs.nixlore.dev>
In-Reply-To: <604671@nixpkgs.nixlore.dev>
References: <604671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604671/commits/b1e4ef941b9d589c3038d807ffda6d74c6a30ff6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
