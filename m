From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomuks-web: 26.11.1 -> 26.12
Date: Wed, 16 Dec 2026 16:49:00 +0000
Message-ID: <603265.patch.bfb62664477a@nixpkgs.nixlore.dev>
In-Reply-To: <603265@nixpkgs.nixlore.dev>
References: <603265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603265/commits/bfb62664477a23dfc0d6a6e87425c7dc7fd788d9
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gomuks/gomuks/releases/tag/v0.2612.0
---
 pkgs/by-name/go/gomuks-web/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
index 0532ca06f9fa..b9c0405ec416 100644
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ b/pkgs/by-name/go/gomuks-web/package.nix
@@ -11,8 +11,8 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomuks-web";
-  version = "26.11.1";
-  tag = "v0.2611.1";
+  version = "26.12";
+  tag = "v0.2612.0";
 
   src = fetchFromGitHub {
     owner = "gomuks";
