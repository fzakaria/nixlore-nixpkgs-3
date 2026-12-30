From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzim: 9.8.2 -> 9.9.1
Date: Wed, 30 Dec 2026 18:45:33 +0000
Message-ID: <609531.patch.a77f5c55809c@nixpkgs.nixlore.dev>
In-Reply-To: <609531@nixpkgs.nixlore.dev>
References: <609531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609531/commits/a77f5c55809ccaf99d011cb266d559a006145764
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libzim/package.nix b/pkgs/by-name/li/libzim/package.nix
index b5069a4bbc99..3b07a261b8e4 100644
--- a/pkgs/by-name/li/libzim/package.nix
+++ b/pkgs/by-name/li/libzim/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libzim";
-  version = "9.8.2";
+  version = "9.9.1";
 
   src = fetchFromGitHub {
     owner = "openzim";
     repo = "libzim";
     tag = finalAttrs.version;
-    hash = "sha256-62pOuWI6l11PMoyumQzAZVd3f5vag1jtm8TSBsRi4sE=";
+    hash = "sha256-4ksVccoObQTZ6WgxZa/FVTCmFRoXNw4KRmSswoj8hrk=";
   };
 
   nativeBuildInputs = [
