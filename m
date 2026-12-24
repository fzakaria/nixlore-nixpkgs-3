From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prowlarr: add connor-grady as maintainer
Date: Thu, 24 Dec 2026 14:44:38 +0000
Message-ID: <606941.patch.0aa2e6e07425@nixpkgs.nixlore.dev>
In-Reply-To: <606941@nixpkgs.nixlore.dev>
References: <606941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606941/commits/0aa2e6e074251db3ef75e10e585d1de87d3d196a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d38520327b3ba5e9a9aa0ad44788476885685597)
---
 pkgs/by-name/pr/prowlarr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
index e75470db6ac6..d4ac2dde16d2 100644
--- a/pkgs/by-name/pr/prowlarr/package.nix
+++ b/pkgs/by-name/pr/prowlarr/package.nix
@@ -169,6 +169,7 @@ buildDotnetModule {
     maintainers = with lib.maintainers; [
       pizzapim
       nyanloutre
+      connor-grady
     ];
     mainProgram = "Prowlarr";
     # platforms inherited from dotnet-sdk.
