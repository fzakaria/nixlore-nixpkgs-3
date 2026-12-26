From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mango: 0.19.18 -> 0.19.21
Date: Sat, 26 Dec 2026 08:59:39 +0000
Message-ID: <607555.patch.3b937e41584d@nixpkgs.nixlore.dev>
In-Reply-To: <607555@nixpkgs.nixlore.dev>
References: <607555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607555/commits/3b937e41584db9987ba2623ba85dbe2af93ca83b
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index 5e98dd96ce4b..e63e765b43d7 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -27,13 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
   pname = "mango";
-  version = "0.19.18";
+  version = "0.19.21";
 
   src = fetchFromGitHub {
     owner = "mangowm";
     repo = "mango";
     tag = finalAttrs.version;
-    hash = "sha256-BqTdhyN9axwqMTAuNz+Ko+9FgAqmgYsz3LVyeq9rMwE=";
+    hash = "sha256-Xbeg/HmY3GVfCH63cfySX6qmfoXMCKESu2BpFIvPOvI=";
   };
 
   nativeBuildInputs = [
