From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] betterleaks: enable __structuredAttrs
Date: Wed, 16 Dec 2026 09:12:31 +0000
Message-ID: <603118.patch.bd45c318ef1e@nixpkgs.nixlore.dev>
In-Reply-To: <603118@nixpkgs.nixlore.dev>
References: <603118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603118/commits/bd45c318ef1e329455613617dacd3a30c1d47b1b
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterleaks/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
index eaf521dd3a39..f7fe078d4545 100644
--- a/pkgs/by-name/be/betterleaks/package.nix
+++ b/pkgs/by-name/be/betterleaks/package.nix
@@ -9,6 +9,7 @@
 buildGoModule (finalAttrs: {
   pname = "betterleaks";
   version = "2.0.2";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "betterleaks";
