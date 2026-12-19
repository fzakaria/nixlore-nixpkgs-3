From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eid-mw: 5.2.2 -> 6.0.0
Date: Sat, 19 Dec 2026 11:36:51 +0000
Message-ID: <604613.patch.156644d9eff2@nixpkgs.nixlore.dev>
In-Reply-To: <604613@nixpkgs.nixlore.dev>
References: <604613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604613/commits/156644d9eff2699191d3ed11fc25f050e7b06942
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa7ab80b9905bdd84950fb4825f22a748a6cdf4f)
---
 pkgs/by-name/ei/eid-mw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ei/eid-mw/package.nix b/pkgs/by-name/ei/eid-mw/package.nix
index 863d5d7e7e8b..7a318cb77974 100644
--- a/pkgs/by-name/ei/eid-mw/package.nix
+++ b/pkgs/by-name/ei/eid-mw/package.nix
@@ -23,13 +23,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "eid-mw";
   # NOTE: Don't just blindly update to the latest version/tag. Releases are always for a specific OS.
-  version = "5.2.2";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "Fedict";
     repo = "eid-mw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SPcm7zjI/riHbyxfcQnmVZA2WgzRWkyiMTIdj2mUQag=";
+    hash = "sha256-+bXqksmaiJzcm59d+5vJIq7dcB60P7uf3d5nIyj74L4=";
   };
 
   postPatch = ''
