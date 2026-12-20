From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dasel: 3.12.0 -> 3.12.1
Date: Sun, 20 Dec 2026 21:42:03 +0000
Message-ID: <605233.patch.0b59bc22c03d@nixpkgs.nixlore.dev>
In-Reply-To: <605233@nixpkgs.nixlore.dev>
References: <605233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605233/commits/0b59bc22c03d8c9096846d7f9f1439187f820bc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dasel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dasel/package.nix b/pkgs/by-name/da/dasel/package.nix
index 8e1fcd466870..552ae81da59a 100644
--- a/pkgs/by-name/da/dasel/package.nix
+++ b/pkgs/by-name/da/dasel/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dasel";
-  version = "3.12.0";
+  version = "3.12.1";
 
   src = fetchFromGitHub {
     owner = "TomWright";
     repo = "dasel";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KivooQ5FsYKV8EVGLkpA4lstXnthB8i5SarsiPfyfa0=";
+    hash = "sha256-Y94OcRyEZTcyedc3ZElCcgXgxkMjsIv9siV85NinxMU=";
   };
 
-  vendorHash = "sha256-yLolnDsmTK4rhSyuivSh4A3aCPpN7E5RgP8zP+6ip5w=";
+  vendorHash = "sha256-zPoYESzWLkhjqzGFQQHcdmtOQBVfJ6YFSWVAQZntM2w=";
 
   ldflags = [
     "-s"
