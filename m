From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speedread: fix version
Date: Sun, 27 Dec 2026 00:09:54 +0000
Message-ID: <607823.patch.2c90657d464f@nixpkgs.nixlore.dev>
In-Reply-To: <607823@nixpkgs.nixlore.dev>
References: <607823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607823/commits/2c90657d464fd6bebb9d21c4975c0ca0c661d883
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speedread/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/speedread/package.nix b/pkgs/by-name/sp/speedread/package.nix
index a03368cdb878..47e313099de7 100644
--- a/pkgs/by-name/sp/speedread/package.nix
+++ b/pkgs/by-name/sp/speedread/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "speedread";
-  version = "unstable-2016-09-21";
+  version = "1.0-unstable-2016-09-21";
 
   src = fetchFromGitHub {
     owner = "pasky";
