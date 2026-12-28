From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-gmessages: 26.12 -> 0.2612.0
Date: Mon, 28 Dec 2026 11:38:13 +0000
Message-ID: <608428.patch.7c7d5c93efc9@nixpkgs.nixlore.dev>
In-Reply-To: <608428@nixpkgs.nixlore.dev>
References: <608428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608428/commits/7c7d5c93efc9e8148ef6b1b3342c220206b8ab9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-gmessages/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
index 3ba6f8296b5c..fdcd4a0afc74 100644
--- a/pkgs/by-name/ma/mautrix-gmessages/package.nix
+++ b/pkgs/by-name/ma/mautrix-gmessages/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-gmessages";
-  version = "26.12";
+  version = "0.2612.0";
   tag = "v0.2612.0";
 
   src = fetchFromGitHub {
