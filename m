From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reredirect: fix version
Date: Thu, 31 Dec 2026 00:51:22 +0000
Message-ID: <609654.patch.c9349d0df706@nixpkgs.nixlore.dev>
In-Reply-To: <609654@nixpkgs.nixlore.dev>
References: <609654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609654/commits/c9349d0df706a74db1d3e7bdc2e18beae505cb94
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reredirect/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reredirect/package.nix b/pkgs/by-name/re/reredirect/package.nix
index 9cb204780971..6b1aa5915c69 100644
--- a/pkgs/by-name/re/reredirect/package.nix
+++ b/pkgs/by-name/re/reredirect/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reredirect";
-  version = "unstable-2026-02-15";
+  version = "0.4-unstable-2026-02-15";
 
   src = fetchFromGitHub {
     owner = "jerome-pouiller";
