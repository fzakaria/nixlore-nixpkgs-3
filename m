From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpac-unstable: 26.07.0-unstable-2026-11-18 -> 26.07.0-unstable-2026-12-17
Date: Mon, 21 Dec 2026 11:02:52 +0000
Message-ID: <605440.patch.3bd3d8cd9615@nixpkgs.nixlore.dev>
In-Reply-To: <605440@nixpkgs.nixlore.dev>
References: <605440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605440/commits/3bd3d8cd96151cb9abb77431580c2547f67dffa8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c4c38f90f25b29550bc22bb0bfe3e4b2e1d5c39)
---
 pkgs/by-name/gp/gpac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index 56b580dd6fd2..39bd65b5be4f 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -86,12 +86,12 @@ let
     };
   };
   unstable = {
-    version = "26.07.0-unstable-2026-11-18";
+    version = "26.07.0-unstable-2026-12-17";
     src = fetchFromGitHub {
       owner = "gpac";
       repo = "gpac";
-      rev = "f1991b1b0437182b66e710a4da22d8f081c76c95";
-      hash = "sha256-BTM7RAXFZtiGEIVqLZnYckhMYkglf2yr1DhsIWyjdMg=";
+      rev = "372ac036e368ccea7ec6618f0e56475e40726f6e";
+      hash = "sha256-2tSQcequ5UHHoSSZ3NNGItRQ0PgW3OIOif4Ofvbtu8Q=";
     };
     updateScript = unstableGitUpdater {
       tagFormat = "v*";
