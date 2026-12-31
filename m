From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] augustus-go: 0.17.0 -> 0.17.2
Date: Thu, 31 Dec 2026 01:00:59 +0000
Message-ID: <609658.patch.297968bf5348@nixpkgs.nixlore.dev>
In-Reply-To: <609658@nixpkgs.nixlore.dev>
References: <609658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609658/commits/297968bf5348cf32e30806449ffd93634501c0fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/augustus-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/augustus-go/package.nix b/pkgs/by-name/au/augustus-go/package.nix
index 5668077a1d2e..235fb0eaa755 100644
--- a/pkgs/by-name/au/augustus-go/package.nix
+++ b/pkgs/by-name/au/augustus-go/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "augustus-go";
-  version = "0.17.0";
+  version = "0.17.2";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "augustus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hy1wU+poCxyRAKnDVhvLPY/2NDOpOtaG9h1+I/d1N7o=";
+    hash = "sha256-xNSJ6YsW9hCZRAoYve6fbnkWOSBRgRmfLkyyGluFwe8=";
   };
 
   vendorHash = "sha256-Ni7pSiOZN1PxDpHRPPz0KY7Pga/q6YakObflP1ifsrM=";
