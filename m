From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmscon: 10.1.2 -> 10.1.3
Date: Wed, 30 Dec 2026 00:41:00 +0000
Message-ID: <609218.patch.010450566939@nixpkgs.nixlore.dev>
In-Reply-To: <609218@nixpkgs.nixlore.dev>
References: <609218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609218/commits/010450566939e22367b72a306ac492533d8c7596
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b8d366dab0c19c5882c847e871baaca67db56ed)
---
 pkgs/by-name/km/kmscon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index 42ea8d1fd883..b94b35873122 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -33,13 +33,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kmscon";
-  version = "10.1.2";
+  version = "10.1.3";
 
   src = fetchFromGitHub {
     owner = "kmscon";
     repo = "kmscon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qW2g3Xh9DVe6kNs/vKp3AKsbsPUf4agJjDBgA78XT40=";
+    hash = "sha256-2iot/EFBMbYVIJEFV+3LBC22cbexuwQdVR6dopADRqg=";
   };
 
   strictDeps = true;
