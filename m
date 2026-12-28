From: "Daniel Minks" <danielminks1230@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-oauth: 0.18.0 -> 0.19.0
Date: Mon, 28 Dec 2026 16:59:04 +0000
Message-ID: <608580.patch.a03320c77929@nixpkgs.nixlore.dev>
In-Reply-To: <608580@nixpkgs.nixlore.dev>
References: <608580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608580/commits/a03320c77929cdd385263b977a04f2437bd1dc3b
X-GitHub-Login: minksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-oauth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-oauth/package.nix b/pkgs/by-name/gi/git-credential-oauth/package.nix
index ebe2e241e3c2..c92505561802 100644
--- a/pkgs/by-name/gi/git-credential-oauth/package.nix
+++ b/pkgs/by-name/gi/git-credential-oauth/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-credential-oauth";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "hickford";
     repo = "git-credential-oauth";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-A9LXnjBp8no9zk59wQpEH6LJS7aKUXNCl9jceI3xsNU=";
+    hash = "sha256-t4M9QCE6wOG2WaynoZptDIXTaI5JI0Cl61BUp9C3Pw0=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
