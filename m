From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stderred: fix version
Date: Sun, 27 Dec 2026 02:13:20 +0000
Message-ID: <607861.patch.f2b27c616961@nixpkgs.nixlore.dev>
In-Reply-To: <607861@nixpkgs.nixlore.dev>
References: <607861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607861/commits/f2b27c6169611338d2d40c0b3a7aae8d73c6df91
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stderred/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stderred/package.nix b/pkgs/by-name/st/stderred/package.nix
index 968a7306702f..a8eed0334599 100644
--- a/pkgs/by-name/st/stderred/package.nix
+++ b/pkgs/by-name/st/stderred/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stderred";
-  version = "unstable-2021-04-28";
+  version = "1.0-unstable-2021-04-28";
 
   src = fetchFromGitHub {
     owner = "ku1ik";
