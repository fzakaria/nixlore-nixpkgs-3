From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/by-name/ru/rustpbx/package.nix
Date: Tue, 08 Dec 2026 08:42:17 +0000
Message-ID: <599123.patch.1ee25567bc1f@nixpkgs.nixlore.dev>
In-Reply-To: <599123@nixpkgs.nixlore.dev>
References: <599123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599123/commits/1ee25567bc1fb1acdfaf23b5c4f557d686f6c4b1
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208084217.VkhDxAl8etL3QH8qlr7h2t7_5es3krqAjAF6paEB76s@z>

Co-authored-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/ru/rustpbx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustpbx/package.nix b/pkgs/by-name/ru/rustpbx/package.nix
index b1fd1133707f..11bcbdff006b 100644
--- a/pkgs/by-name/ru/rustpbx/package.nix
+++ b/pkgs/by-name/ru/rustpbx/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustpbx";
-  version = "0.5.2-rc";
+  version = "0.5.2";
   __structuredAttrs = true;
 
   # Upstream test suite is timing- and network-dependent and fails in the
