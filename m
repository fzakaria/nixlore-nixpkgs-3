From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crun: 1.31 -> 1.32
Date: Fri, 18 Dec 2026 17:42:22 +0000
Message-ID: <604322.patch.a41659729891@nixpkgs.nixlore.dev>
In-Reply-To: <604322@nixpkgs.nixlore.dev>
References: <604322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604322/commits/a41659729891d33079a685342b08467bb53e6067
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
index 991c963d112a..30668a6f5cc1 100644
--- a/pkgs/by-name/cr/crun/package.nix
+++ b/pkgs/by-name/cr/crun/package.nix
@@ -57,13 +57,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "crun";
-  version = "1.31";
+  version = "1.32";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "crun";
     tag = finalAttrs.version;
-    hash = "sha256-2HJBv5Rsq1+Q7OMB5U8yDm06TdqP+ZGx+pQp7O83Wno=";
+    hash = "sha256-IBT75gldQA2ePsOiuAgkxm7nmAIXlfn0GsXAoRJUErI=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
