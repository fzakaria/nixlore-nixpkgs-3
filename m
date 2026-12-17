From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autobrr: 1.92.0 -> 1.93.0
Date: Thu, 17 Dec 2026 18:55:06 +0000
Message-ID: <603883.patch.462af42cf3c6@nixpkgs.nixlore.dev>
In-Reply-To: <603883@nixpkgs.nixlore.dev>
References: <603883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603883/commits/462af42cf3c6d218850f21e4c929224d735bbf97
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b7bd1287805cbb5d93e95436a7b971f66d71b722)
---
 pkgs/by-name/au/autobrr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index d6ffcc1f92e7..b418dd5609e9 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -18,13 +18,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "autobrr";
-  version = "1.92.0";
+  version = "1.93.0";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "autobrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bGSYI2l1+Vu8A9/QlDYyvfmJNUCgKPRc0K9v+OlNAkc=";
+    hash = "sha256-0ZZvX4V8UVZVhyoMFTFHF6WBJ3qwpNswtSKeInBojhY=";
   };
 
   vendorHash = "sha256-mLlO+6JQtiwBibqUxc9MsZ//LqQlRS2ICtPozr7JevY=";
