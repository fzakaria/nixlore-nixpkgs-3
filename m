From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] naproche: fix version
Date: Thu, 31 Dec 2026 20:59:52 +0000
Message-ID: <609955.patch.a81dddb5fc5b@nixpkgs.nixlore.dev>
In-Reply-To: <609955@nixpkgs.nixlore.dev>
References: <609955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609955/commits/a81dddb5fc5b10b54b58beb8bb37d4f273dd4c25
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naproche/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/naproche/package.nix b/pkgs/by-name/na/naproche/package.nix
index 7e76fa3217ba..0fc960a2a058 100644
--- a/pkgs/by-name/na/naproche/package.nix
+++ b/pkgs/by-name/na/naproche/package.nix
@@ -9,7 +9,7 @@
 with haskellPackages;
 mkDerivation {
   pname = "Naproche-SAD";
-  version = "unstable-2024-05-19";
+  version = "0-unstable-2024-05-19";
 
   src = fetchFromGitHub {
     owner = "naproche";
