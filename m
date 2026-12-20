From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-ktop: 0.8.0 -> 0.8.1
Date: Sun, 20 Dec 2026 07:56:36 +0000
Message-ID: <604970.patch.a8b6911166ed@nixpkgs.nixlore.dev>
In-Reply-To: <604970@nixpkgs.nixlore.dev>
References: <604970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604970/commits/a8b6911166ed688c5a384c506b9420425bc4b994
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-ktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-ktop/package.nix b/pkgs/by-name/ku/kubectl-ktop/package.nix
index e43288169a2b..17762979d672 100644
--- a/pkgs/by-name/ku/kubectl-ktop/package.nix
+++ b/pkgs/by-name/ku/kubectl-ktop/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-ktop";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "vladimirvivien";
     repo = "ktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I/YovtEswqjAIWk3X7HS+VUD4N5kjzOa+F2TXY+DZ2c=";
+    hash = "sha256-ePFdvJVBYApKN4yzWNne07dUhAhqkKpg6Jcnbmw0lts=";
   };
 
   vendorHash = "sha256-wacVcZi6kJ1LGi4vv+ScZKKNt7qxi4uqNLcQjjyKzIs=";
