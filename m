From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xygrib: fix version
Date: Tue, 29 Dec 2026 23:09:14 +0000
Message-ID: <609196.patch.dc6ab4a49d87@nixpkgs.nixlore.dev>
In-Reply-To: <609196@nixpkgs.nixlore.dev>
References: <609196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609196/commits/dc6ab4a49d87253c3b7aa066f640fd5be93bd0a2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xy/xygrib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xy/xygrib/package.nix b/pkgs/by-name/xy/xygrib/package.nix
index 0d75836e8cb0..fb9017ef2efd 100644
--- a/pkgs/by-name/xy/xygrib/package.nix
+++ b/pkgs/by-name/xy/xygrib/package.nix
@@ -12,7 +12,7 @@
 }:
 
 stdenv.mkDerivation {
-  version = "unstable-2022-05-16";
+  version = "1.2.6.1-unstable-2022-05-16";
   pname = "xygrib";
 
   src = fetchFromGitHub {
