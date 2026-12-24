From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-oauth: 0.18.0 -> 0.18.1
Date: Thu, 24 Dec 2026 01:31:39 +0000
Message-ID: <606731.patch.24ba546f326d@nixpkgs.nixlore.dev>
In-Reply-To: <606731@nixpkgs.nixlore.dev>
References: <606731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606731/commits/24ba546f326d3c983dcb7aac7c9ffa299fd62fb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-oauth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-oauth/package.nix b/pkgs/by-name/gi/git-credential-oauth/package.nix
index ebe2e241e3c2..43c1e82a4596 100644
--- a/pkgs/by-name/gi/git-credential-oauth/package.nix
+++ b/pkgs/by-name/gi/git-credential-oauth/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-credential-oauth";
-  version = "0.18.0";
+  version = "0.18.1";
 
   src = fetchFromGitHub {
     owner = "hickford";
     repo = "git-credential-oauth";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-A9LXnjBp8no9zk59wQpEH6LJS7aKUXNCl9jceI3xsNU=";
+    hash = "sha256-TAQWYrlhvAjVx+C/UBDM5mRktYMvHBc37m0zNY/RdBE=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
