From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sipsak: 0.9.8.1-unstable-2023-06-02 -> 0.9.7-unstable-2026-12-22
Date: Mon, 28 Dec 2026 21:40:20 +0000
Message-ID: <608676.patch.9643e7b6d468@nixpkgs.nixlore.dev>
In-Reply-To: <608676@nixpkgs.nixlore.dev>
References: <608676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608676/commits/9643e7b6d468324caac8941ebff1baf3b7e7139a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sipsak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sipsak/package.nix b/pkgs/by-name/si/sipsak/package.nix
index 8f968dec1702..bd44c0b54d85 100644
--- a/pkgs/by-name/si/sipsak/package.nix
+++ b/pkgs/by-name/si/sipsak/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sipsak";
-  version = "0.9.8.1-unstable-2023-06-02";
+  version = "0.9.7-unstable-2026-12-22";
 
   src = fetchFromGitHub {
     owner = "nils-ohlmeier";
     repo = "sipsak";
-    rev = "ed6a911f07012c9fdf7f5a27970bb5fc0ee541fb";
-    hash = "sha256-YoiBg6hvuUbo7VnnP4JJJCkmSjxBhtlNpWq/5XzYK7E=";
+    rev = "b11fc121a2e61a4c717edc39439f9137ee792574";
+    hash = "sha256-47LSxWxSOse5qweX8zW95oqAEhQ98Rx0T6NiOFgEKfw=";
   };
 
   nativeBuildInputs = [
