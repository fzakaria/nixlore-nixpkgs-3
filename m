From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtree: 1.14.9 -> 1.14.10
Date: Fri, 01 Jan 2027 14:21:33 +0000
Message-ID: <610165.patch.4c12c42e17bc@nixpkgs.nixlore.dev>
In-Reply-To: <610165@nixpkgs.nixlore.dev>
References: <610165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610165/commits/4c12c42e17bcaa39e52780471a9b3475b25e3edc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2c2d266d28188e1d9236ccbfdefc1c1bd06e322)
---
 pkgs/by-name/gt/gtree/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gt/gtree/package.nix b/pkgs/by-name/gt/gtree/package.nix
index f2a9ba572ad6..6e719b1f47f0 100644
--- a/pkgs/by-name/gt/gtree/package.nix
+++ b/pkgs/by-name/gt/gtree/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gtree";
-  version = "1.14.9";
+  version = "1.14.10";
 
   src = fetchFromGitHub {
     owner = "ddddddO";
     repo = "gtree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MD9FYigqmYwprrj5dezB3vOrV1uGOrWHI7TuptP4tjo=";
+    hash = "sha256-QYAXF8zPMEA6iVQBIUl6gEnJZ37eckdsOfOK1xj/rYs=";
   };
 
-  vendorHash = "sha256-Vd5VKKl79Qu5R7jOYS1CTtQuAis9vWUbpBWnEI7sgpk=";
+  vendorHash = "sha256-xk/V+bRGRQkFZ491OkQhrC9XMB5e9P6g4sRKPDTL00A=";
 
   subPackages = [
     "cmd/gtree"
