From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-desktop: 2.1.0-pre1-unstable-2026-11-07 -> 2.1.0-pre2-unstable-2026-12-20
Date: Mon, 23 Nov 2026 08:52:40 +0000
Message-ID: <592024.patch.ec4faf2e2ae3@nixpkgs.nixlore.dev>
In-Reply-To: <592024@nixpkgs.nixlore.dev>
References: <592024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592024/commits/ec4faf2e2ae337b56d1185ba972b7a5abf9312a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
index 23e01c8d0ddc..90d9a2afdeec 100644
--- a/pkgs/by-name/je/jellyfin-desktop/package.nix
+++ b/pkgs/by-name/je/jellyfin-desktop/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "jellyfin-desktop";
-  version = "2.1.0-pre1-unstable-2026-11-07";
+  version = "2.1.0-pre2-unstable-2026-12-20";
 
   src = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin-desktop";
-    rev = "3fa72e5df57ab52c907b65bb42f2a05b7ae25cd6";
-    hash = "sha256-vxWqt9Xa/cggdfZMqzHhbQ0TTXfKaZ6jlHx8Lcg2rQQ=";
+    rev = "d8cf8516b0004a7d2716188bf338173d3220be45";
+    hash = "sha256-zTSJfVzrqOrkxUK49l917Z6z0haSy0KBHPfXZwrH90g=";
     fetchSubmodules = true;
   };
   patches = [
