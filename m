From: "Daniel Minks" <danielminks1230@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-oauth: 0.18.0 -> 0.19.0
Date: Mon, 28 Dec 2026 16:59:04 +0000
Message-ID: <608580.patch.b7e423645352@nixpkgs.nixlore.dev>
In-Reply-To: <608580@nixpkgs.nixlore.dev>
References: <608580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608580/commits/b7e423645352dcbb139944f7c6e9c7672c150423
X-GitHub-Login: minksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-oauth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-credential-oauth/package.nix b/pkgs/by-name/gi/git-credential-oauth/package.nix
index ebe2e241e3c2..169f73045866 100644
--- a/pkgs/by-name/gi/git-credential-oauth/package.nix
+++ b/pkgs/by-name/gi/git-credential-oauth/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-credential-oauth";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "hickford";
