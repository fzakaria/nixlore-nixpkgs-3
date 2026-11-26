From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] dart_frog_cli: remove redundant strictDeps / structuredAttrs
Date: Thu, 26 Nov 2026 14:41:51 +0000
Message-ID: <593662.patch.1338b4320055@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/1338b432005591281c53cd2e2bbb7176ae6ee0a5
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144151.AK-c-txMqOTRsOHVDm2DDByYqRazlimxklPw8mSzzJs@z>

---
 pkgs/by-name/da/dart_frog_cli/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/da/dart_frog_cli/package.nix b/pkgs/by-name/da/dart_frog_cli/package.nix
index 8e34f206bf52..2a1700386d27 100644
--- a/pkgs/by-name/da/dart_frog_cli/package.nix
+++ b/pkgs/by-name/da/dart_frog_cli/package.nix
@@ -9,9 +9,6 @@ buildDartApplication (finalAttrs: {
   pname = "dart_frog_cli";
   version = "1.2.14";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   src = fetchFromGitHub {
     owner = "dart-frog-dev";
     repo = "dart_frog";
