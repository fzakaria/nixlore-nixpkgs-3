From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-hass-agent: 14.19.0 -> 14.19.1
Date: Tue, 15 Dec 2026 03:16:23 +0000
Message-ID: <602620.patch.d734fe9f69e0@nixpkgs.nixlore.dev>
In-Reply-To: <602620@nixpkgs.nixlore.dev>
References: <602620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602620/commits/d734fe9f69e026ce2b37e920322eb7b3414560b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-hass-agent/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/go-hass-agent/package.nix b/pkgs/by-name/go/go-hass-agent/package.nix
index 75f49f2aaef6..58517e82f720 100644
--- a/pkgs/by-name/go/go-hass-agent/package.nix
+++ b/pkgs/by-name/go/go-hass-agent/package.nix
@@ -9,20 +9,20 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "go-hass-agent";
-  version = "14.19.0";
+  version = "14.19.1";
 
   src = fetchFromGitHub {
     owner = "joshuar";
     repo = "go-hass-agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ApaNeScISB3qVUZ7aDAjL/ufNvm7VhB/NhdmPBB3cS0=";
+    hash = "sha256-P9GBeVkxEmZmF0V38zAry/jytUGOI67GIdzGCApR6zc=";
   };
 
-  vendorHash = "sha256-+JCAolvTS/gkHZg9x1aLg6x9b6NJoXT/FY9V96ojFq8=";
+  vendorHash = "sha256-pFpOQP9lIVtAQzcQFRJxQkT+f8EEROa1I/+/TYBjNxw=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-PZt7yIqAN/5UkKwZhAD4ZXaZvAbA6aeBsoacCzsJpeE=";
+    hash = "sha256-hTA8YeUWJwUFX5E5lpk8GaQVsCmpOSGOErZAmQRB8ic=";
   };
 
   overrideModAttrs = oldAttrs: {
