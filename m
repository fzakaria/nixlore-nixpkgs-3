From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reticulum-go: 1.6.1 -> 1.6.3
Date: Wed, 16 Dec 2026 19:08:18 +0000
Message-ID: <603350.patch.9a7832e82536@nixpkgs.nixlore.dev>
In-Reply-To: <603350@nixpkgs.nixlore.dev>
References: <603350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603350/commits/9a7832e82536549283e9161c7d25464b916f6c1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reticulum-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reticulum-go/package.nix b/pkgs/by-name/re/reticulum-go/package.nix
index bd936dd0ecd8..5ea779e07e3d 100644
--- a/pkgs/by-name/re/reticulum-go/package.nix
+++ b/pkgs/by-name/re/reticulum-go/package.nix
@@ -8,14 +8,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "reticulum-go";
-  version = "1.6.1";
+  version = "1.6.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Quad4-Software";
     repo = "Reticulum-Go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IeRjm9Vv/jHzruPghC602C0ez9SNvDl0rPqmrxvQH+E=";
+    hash = "sha256-oqBUkMKf8vGXROYPvD+iuq8tQJBdXUU5yXp2ciYgddg=";
   };
 
   vendorHash = null;
