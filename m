From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shrikhand: fix version
Date: Fri, 25 Dec 2026 23:48:45 +0000
Message-ID: <607450.patch.2d11788908d7@nixpkgs.nixlore.dev>
In-Reply-To: <607450@nixpkgs.nixlore.dev>
References: <607450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607450/commits/2d11788908d70c683da0122f9421620635799dcf
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shrikhand/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shrikhand/package.nix b/pkgs/by-name/sh/shrikhand/package.nix
index 173c3b3e6c54..bafc62df8ad5 100644
--- a/pkgs/by-name/sh/shrikhand/package.nix
+++ b/pkgs/by-name/sh/shrikhand/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "shrikhand";
-  version = "unstable-2016-03-03";
+  version = "0-unstable-2016-03-03";
 
   src = fetchFromGitHub {
     owner = "jonpinhorn";
