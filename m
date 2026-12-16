From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] betterleaks: enable __structuredAttrs
Date: Wed, 16 Dec 2026 09:12:29 +0000
Message-ID: <603118.patch.89875444ed42@nixpkgs.nixlore.dev>
In-Reply-To: <603118@nixpkgs.nixlore.dev>
References: <603118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603118/commits/89875444ed4243c9ecb5ca3e8c282d329c6c72f0
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterleaks/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
index a4fba39c077c..282f99f53e18 100644
--- a/pkgs/by-name/be/betterleaks/package.nix
+++ b/pkgs/by-name/be/betterleaks/package.nix
@@ -11,6 +11,7 @@
 buildGoModule (finalAttrs: {
   pname = "betterleaks";
   version = "1.10.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "betterleaks";
