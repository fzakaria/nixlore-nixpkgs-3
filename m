From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-meta: 26.12 -> 0.2612.0
Date: Sun, 27 Dec 2026 21:29:09 +0000
Message-ID: <608229.patch.b976d34813ea@nixpkgs.nixlore.dev>
In-Reply-To: <608229@nixpkgs.nixlore.dev>
References: <608229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608229/commits/b976d34813ea6da6185a15250d239f8ccf2acb6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-meta/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 9c570e1d47c3..051cfd571282 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-meta";
-  version = "26.12";
+  version = "0.2612.0";
   tag = "v0.2612.0";
 
   subPackages = [
