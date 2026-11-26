From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] webdev: remove redundant strictDeps / structuredAttrs
Date: Thu, 26 Nov 2026 14:41:55 +0000
Message-ID: <593662.patch.24065ca1adca@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/24065ca1adcafe5f0be946f299f56b53aa3a8f99
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144155.Z_SyEBlrMmjOnw5hj7FCVTEtM8FUJ5fq-o9RkIzKCzQ@z>

---
 pkgs/by-name/we/webdev/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/we/webdev/package.nix b/pkgs/by-name/we/webdev/package.nix
index cec9d4ca6edb..249923ca674a 100644
--- a/pkgs/by-name/we/webdev/package.nix
+++ b/pkgs/by-name/we/webdev/package.nix
@@ -11,9 +11,6 @@ buildDartApplication (finalAttrs: {
   pname = "webdev";
   version = "3.8.1";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   src = fetchFromGitHub {
     owner = "dart-lang";
     repo = "webdev";
