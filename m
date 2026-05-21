From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] ffmpreg: fix version date
Date: Thu, 21 May 2026 14:28:41 +0000
Message-ID: <522675.patch.e89b798b415a@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/e89b798b415a8f0362fb2e6f558c73e5fb16efe8
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yazaldefilimone/ffmpreg/commit/a6fca970b98357ccd275acd797673ef7cf4ca02f was made at 2026-01-30
---
 pkgs/by-name/ff/ffmpreg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ff/ffmpreg/package.nix b/pkgs/by-name/ff/ffmpreg/package.nix
index 6d2161b71e7a..e7eb2f7da2da 100644
--- a/pkgs/by-name/ff/ffmpreg/package.nix
+++ b/pkgs/by-name/ff/ffmpreg/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "ffmpreg";
-  version = "0.1.2-unstable-2026-03-25";
+  version = "0.1.2-unstable-2026-01-30";
 
   src = fetchFromGitHub {
     owner = "yazaldefilimone";
