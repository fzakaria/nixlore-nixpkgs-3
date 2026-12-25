From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svtplay-dl: 4.211 -> 4.223
Date: Fri, 25 Dec 2026 11:14:56 +0000
Message-ID: <607186.patch.aab918d1bd67@nixpkgs.nixlore.dev>
In-Reply-To: <607186@nixpkgs.nixlore.dev>
References: <607186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607186/commits/aab918d1bd677659ebac2a7493d26768f47755ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svtplay-dl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/svtplay-dl/package.nix b/pkgs/by-name/sv/svtplay-dl/package.nix
index 8f4e5bd5222a..47005842e470 100644
--- a/pkgs/by-name/sv/svtplay-dl/package.nix
+++ b/pkgs/by-name/sv/svtplay-dl/package.nix
@@ -23,7 +23,7 @@ let
     requests-mock
     ;
 
-  version = "4.211";
+  version = "4.223";
 
 in
 
@@ -36,7 +36,7 @@ buildPythonApplication {
     owner = "spaam";
     repo = "svtplay-dl";
     tag = version;
-    hash = "sha256-6doZQN4hXlK/TLSY0VekGwNrZ9WVFOrEYxjxbnariXc=";
+    hash = "sha256-MEVElQqYmHUbufM+MvbTNJqV899qIMT2t8BxehlPNlo=";
   };
 
   build-system = [ setuptools ];
