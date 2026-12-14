From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhx: 5.7 -> 5.8
Date: Mon, 14 Dec 2026 18:50:07 +0000
Message-ID: <602425.patch.c572bb110a89@nixpkgs.nixlore.dev>
In-Reply-To: <602425@nixpkgs.nixlore.dev>
References: <602425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602425/commits/c572bb110a89405fd473e07c33dad4eb9befff28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhx/package.nix b/pkgs/by-name/li/libhx/package.nix
index 3a1f9cd43abc..9e8d8d4e8aab 100644
--- a/pkgs/by-name/li/libhx/package.nix
+++ b/pkgs/by-name/li/libhx/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libhx";
-  version = "5.7";
+  version = "5.8";
 
   src = fetchFromCodeberg {
     tag = "v${finalAttrs.version}";
     owner = "jengelh";
     repo = "libhx";
-    hash = "sha256-F3uRbM5MHZscA0bQWZ3TzidTVjXoKaaR+7lqnbnsDiU=";
+    hash = "sha256-Rh/3HczWN2VhNqiWveNvCRAktPVsFRD1VyZmyZSRf5Q=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
