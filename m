From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pappl: 1.4.12 -> 1.4.13
Date: Tue, 15 Dec 2026 07:26:10 +0000
Message-ID: <602664.patch.1cae09deb0ca@nixpkgs.nixlore.dev>
In-Reply-To: <602664@nixpkgs.nixlore.dev>
References: <602664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602664/commits/1cae09deb0ca7b83d1d403b17f53143e5accd119
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: Ied12aaf6089c04e0bb79f57bbbea6f966a6a6964
(cherry picked from commit 22ec09c7cf5b389773c772ff1faafa008055e8af)
---
 pkgs/by-name/pa/pappl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pappl/package.nix b/pkgs/by-name/pa/pappl/package.nix
index 679a5b618465..5a07feaf2004 100644
--- a/pkgs/by-name/pa/pappl/package.nix
+++ b/pkgs/by-name/pa/pappl/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pappl";
-  version = "1.4.12";
+  version = "1.4.13";
 
   src = fetchFromGitHub {
     owner = "michaelrsweet";
     repo = "pappl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WDMw8uWmUTk7LBZJbBxP6dZblNyTY4Ykt+Ab9CEondE=";
+    hash = "sha256-ph3QiyVphcv6FRLXZ2uTXelOmzxDLtHGGYcJaDFNxiI=";
   };
 
   outputs = [
