From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prowlarr: add connor-grady as maintainer
Date: Sun, 20 Dec 2026 22:48:54 +0000
Message-ID: <605247.patch.d38520327b3b@nixpkgs.nixlore.dev>
In-Reply-To: <605247@nixpkgs.nixlore.dev>
References: <605247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605247/commits/d38520327b3ba5e9a9aa0ad44788476885685597
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prowlarr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
index 21b10435c99f..e4a1c5124655 100644
--- a/pkgs/by-name/pr/prowlarr/package.nix
+++ b/pkgs/by-name/pr/prowlarr/package.nix
@@ -168,6 +168,7 @@ buildDotnetModule {
     maintainers = with lib.maintainers; [
       pizzapim
       nyanloutre
+      connor-grady
     ];
     mainProgram = "Prowlarr";
     # platforms inherited from dotnet-sdk.
