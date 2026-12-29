From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireworld: fix version
Date: Tue, 29 Dec 2026 23:04:45 +0000
Message-ID: <609194.patch.dfdb2490d794@nixpkgs.nixlore.dev>
In-Reply-To: <609194@nixpkgs.nixlore.dev>
References: <609194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609194/commits/dfdb2490d7943dbe0ee6662f012d1c0655dbaa54
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireworld/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wireworld/package.nix b/pkgs/by-name/wi/wireworld/package.nix
index 41f9d9ddd6f9..f64ad0e5ba54 100644
--- a/pkgs/by-name/wi/wireworld/package.nix
+++ b/pkgs/by-name/wi/wireworld/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation {
   pname = "wireworld";
-  version = "unstable-2023-05-09";
+  version = "0-unstable-2023-05-09";
 
   src = fetchFromGitLab {
     owner = "blinry";
