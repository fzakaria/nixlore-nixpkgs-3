From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abuild: 3.17.0 -> 3.18.0
Date: Tue, 15 Dec 2026 08:14:57 +0000
Message-ID: <602679.patch.4e3685524e1a@nixpkgs.nixlore.dev>
In-Reply-To: <602679@nixpkgs.nixlore.dev>
References: <602679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602679/commits/4e3685524e1a81040005272204a3fe1dfcab255c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.alpinelinux.org/alpine/abuild/-/compare/3.17.0...3.18.0
(cherry picked from commit 56da80c5c7f62a844fd780d15c41ed2b632ca14f)
---
 pkgs/by-name/ab/abuild/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ab/abuild/package.nix b/pkgs/by-name/ab/abuild/package.nix
index d5eb80d3ccfa..a70b4a0a25db 100644
--- a/pkgs/by-name/ab/abuild/package.nix
+++ b/pkgs/by-name/ab/abuild/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abuild";
-  version = "3.17.0";
+  version = "3.18.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.alpinelinux.org";
     owner = "alpine";
     repo = "abuild";
     tag = finalAttrs.version;
-    hash = "sha256-CiKOvYEidpykufpEwZLvLys97VRhpEabiVEJ6NJexb4=";
+    hash = "sha256-CEmrIn9XDo8ZzCvGNnWWlHZ8B1Qpa2Oj0+lZjWC/tsg=";
   };
 
   buildInputs = [
