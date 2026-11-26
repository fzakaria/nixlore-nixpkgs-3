From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toofan: 2.4.2 -> 2.5.1
Date: Thu, 26 Nov 2026 12:59:11 +0000
Message-ID: <593608.patch.10e83a6c0408@nixpkgs.nixlore.dev>
In-Reply-To: <593608@nixpkgs.nixlore.dev>
References: <593608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593608/commits/10e83a6c0408d2f772d273f2a90f22b8b3a85945
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toofan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toofan/package.nix b/pkgs/by-name/to/toofan/package.nix
index 03e74389f395..cbff189991e8 100644
--- a/pkgs/by-name/to/toofan/package.nix
+++ b/pkgs/by-name/to/toofan/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "toofan";
-  version = "2.4.2";
+  version = "2.5.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "vyrx-dev";
     repo = "toofan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-koYZKGDYI+8JN5fEvBWYbHefGm/oxv61Rw04M/XxoaY=";
+    hash = "sha256-9p/7SKewWf+KQ5GeW5K0Zl+v2JwgX69OyIkrkMBfcR0=";
   };
 
   vendorHash = "sha256-YSjJ8NOL97hXZLnfGYIjoKmARv+gWOsv+5qkl9konnA=";
