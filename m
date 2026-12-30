From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsx: 4.23.16 -> 4.23.18
Date: Wed, 30 Dec 2026 06:25:11 +0000
Message-ID: <609308.patch.0363a0f2e620@nixpkgs.nixlore.dev>
In-Reply-To: <609308@nixpkgs.nixlore.dev>
References: <609308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609308/commits/0363a0f2e620b393aefcbaddf9c4a1a8e5127d3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
index ba4e441b8c2b..4fe50bf34dbc 100644
--- a/pkgs/by-name/ts/tsx/package.nix
+++ b/pkgs/by-name/ts/tsx/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tsx";
-  version = "4.23.16";
+  version = "4.23.18";
 
   src = fetchFromGitHub {
     owner = "privatenumber";
     repo = "tsx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fPGwsKIg0t6QdeHL9nUHluN5Lxln0vL003XhU6Z6pEY=";
+    hash = "sha256-zY/TBVnd9tDu31R2IAkTviXYmz68zlTwY5cp5AxUMyI=";
   };
 
   pnpmDeps = fetchPnpmDeps {
