From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apery: enable __structuredAttrs
Date: Wed, 16 Dec 2026 19:27:21 +0000
Message-ID: <603374.patch.353e82c98ca3@nixpkgs.nixlore.dev>
In-Reply-To: <603374@nixpkgs.nixlore.dev>
References: <603374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603374/commits/353e82c98ca36e4da23ba91850075780216b955c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apery/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
index 5b0d8be1011b..2296301234a5 100644
--- a/pkgs/by-name/ap/apery/package.nix
+++ b/pkgs/by-name/ap/apery/package.nix
@@ -9,6 +9,7 @@
 rustPlatform.buildRustPackage {
   pname = "apery";
   version = "2.1.0-unstable-2024-06-23";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "HiraokaTakuya";
