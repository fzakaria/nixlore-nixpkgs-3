From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readsb: 3.16.22 -> 3.16.23
Date: Sun, 27 Dec 2026 13:09:29 +0000
Message-ID: <608040.patch.b81d3978996e@nixpkgs.nixlore.dev>
In-Reply-To: <608040@nixpkgs.nixlore.dev>
References: <608040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608040/commits/b81d3978996e8534be4139bf167330979cba2ee5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readsb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/readsb/package.nix b/pkgs/by-name/re/readsb/package.nix
index 1fd08b3db91b..3c05265e3411 100644
--- a/pkgs/by-name/re/readsb/package.nix
+++ b/pkgs/by-name/re/readsb/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "readsb";
-  version = "3.16.22";
+  version = "3.16.23";
 
   src = fetchFromGitHub {
     owner = "wiedehopf";
     repo = "readsb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UDWCAocp9tcvX8mJkDIRDOUBNaKb0gV1+BfFsUlQWyU=";
+    hash = "sha256-EYvbASqbWEyeQX7vQHWXPbbciRjrLJVyuZXN0NGUU5g=";
   };
 
   strictDeps = true;
