From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shairport-sync-airplay2: 5.8.2 -> 5.9
Date: Mon, 21 Dec 2026 13:35:08 +0000
Message-ID: <605541.patch.68301a4aea64@nixpkgs.nixlore.dev>
In-Reply-To: <605541@nixpkgs.nixlore.dev>
References: <605541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605541/commits/68301a4aea644b57ea324adab51eccd8acdd1686
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shairport-sync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index 9ac48a4246d3..7b3e99b96986 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -57,13 +57,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shairport-sync";
-  version = "5.8.2";
+  version = "5.9";
 
   src = fetchFromGitHub {
     repo = "shairport-sync";
     owner = "mikebrady";
     tag = finalAttrs.version;
-    hash = "sha256-c1wNX/XxnYOybd0uFZr+C+ZgM8YxiCS+DTJvDlSp6ps=";
+    hash = "sha256-q7S61VmXdR6gWl8E/6ShmS++anHcSAJwDxMNZ2mmtRY=";
   };
 
   nativeBuildInputs = [
