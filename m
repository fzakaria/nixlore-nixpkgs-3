From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] account-utils: 1.4.0 -> 1.5.0
Date: Thu, 24 Dec 2026 15:55:24 +0000
Message-ID: <606960.patch.8a0293ea8e3f@nixpkgs.nixlore.dev>
In-Reply-To: <606960@nixpkgs.nixlore.dev>
References: <606960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606960/commits/8a0293ea8e3fa8f96573c9196cd647e4ecb460e0
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224155524.t_JjifV5hfGg1nkvtfhgExx-3da3Pwa_HyfUmB48CVI@z>

Diff: https://github.com/thkukuk/account-utils/compare/v1.4.0...v1.5.0

Changelog: https://github.com/thkukuk/account-utils/releases/tag/v1.5.0
---
 pkgs/by-name/ac/account-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/account-utils/package.nix b/pkgs/by-name/ac/account-utils/package.nix
index b1c1595689a9..1d230bfacd9e 100644
--- a/pkgs/by-name/ac/account-utils/package.nix
+++ b/pkgs/by-name/ac/account-utils/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "account-utils";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "thkukuk";
     repo = "account-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F0jM7qEpUjDjf0FTMfTNbD3WDoBShE0SyhDKzgI2K0k=";
+    hash = "sha256-BcJGzJGsY77q4N23c4AWgdlDRfn0w7uqVvfaUEEZl7k=";
   };
 
   __structuredAttrs = true;
