From: "Chris Hofstaedtler" <chris@hofstaedtler.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] rectangle: 2.0.5 -> 2.0.6
Date: Thu, 24 Dec 2026 09:42:03 +0000
Message-ID: <606832.patch.b69458a61063@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/b69458a6106315695e06fa54e620441b6931ec80
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094203.UQXlCHqfkp66LGxcrL9YgqFSZ-IG66J4X4ZkL43VBA0@z>

Diff: https://github.com/rxhanson/Rectangle/compare/v2.0.5...v2.0.6
(cherry picked from commit 9a47101b60c72ce3cdb3886c8007cb371d5b231e)
---
 pkgs/by-name/re/rectangle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rectangle/package.nix b/pkgs/by-name/re/rectangle/package.nix
index 4378c63f2a80..1892d6eac2f3 100644
--- a/pkgs/by-name/re/rectangle/package.nix
+++ b/pkgs/by-name/re/rectangle/package.nix
@@ -125,13 +125,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rectangle";
-  version = "2.0.5";
+  version = "2.0.6";
 
   src = fetchFromGitHub {
     owner = "rxhanson";
     repo = "Rectangle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/BXzh/pnUFr36r4y6kl6gcGKjyMadtdRL7wGs5bRGy0=";
+    hash = "sha256-GkXCFciZ3u+Ew/ETHtmWAcdhYQj97LEG6/s2OUDnkxE=";
   };
 
   nativeBuildInputs = [
