From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] primus-lib: fix version date
Date: Thu, 21 May 2026 14:28:55 +0000
Message-ID: <522675.patch.f17d45253638@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/f17d45253638360565f9dc3d76268e2440bb8687
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/amonakov/primus/commit/d1afbf6fce2778c0751eddf19db9882e04f18bfd was made at 2015-03-28
---
 pkgs/by-name/pr/primus-lib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/primus-lib/package.nix b/pkgs/by-name/pr/primus-lib/package.nix
index 9294249a419b..1a4625c04873 100644
--- a/pkgs/by-name/pr/primus-lib/package.nix
+++ b/pkgs/by-name/pr/primus-lib/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "primus-lib";
-  version = "unstable-2015-04-28";
+  version = "unstable-2015-03-28";
 
   src = fetchFromGitHub {
     owner = "amonakov";
