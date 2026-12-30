From: "Vint Leenaars" <v.nixpkgs@lnrs.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mox: 0.0.17 -> 0.0.18
Date: Wed, 30 Dec 2026 09:18:16 +0000
Message-ID: <609351.patch.d237e243eb22@nixpkgs.nixlore.dev>
In-Reply-To: <609351@nixpkgs.nixlore.dev>
References: <609351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609351/commits/d237e243eb22d12795b183a351d00d40bb97e58c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bff957e51d18e5448e211145fffe7c454d8a4eb4)
---
 pkgs/by-name/mo/mox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mox/package.nix b/pkgs/by-name/mo/mox/package.nix
index d4ba9c37b885..fd13bbf70654 100644
--- a/pkgs/by-name/mo/mox/package.nix
+++ b/pkgs/by-name/mo/mox/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mox";
-  version = "0.0.17";
+  version = "0.0.18";
 
   src = fetchFromGitHub {
     owner = "mjl-";
     repo = "mox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9zStO4bxiPUtL7e6h1Z/yDDALgYcIGI0CGoOQUok8Vc=";
+    hash = "sha256-cRQ0Rvn8OrhiRRfJhDjwFUR0Z6SClu+rDxu1HBue/SM=";
   };
 
   # set the version during buildtime
