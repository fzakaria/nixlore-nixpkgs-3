From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] unsure: remove redundant strictDeps
Date: Thu, 26 Nov 2026 14:41:54 +0000
Message-ID: <593662.patch.f16821298d2d@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/f16821298d2d473ae33e4cd3c9b6559b74417d15
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144154.1b4Kzwns2NMdG20C-yHy6ujSlbTtA7CHpmNZcsCaJeg@z>

---
 pkgs/by-name/un/unsure/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/un/unsure/package.nix b/pkgs/by-name/un/unsure/package.nix
index c77d98773fe2..48d16a4af9eb 100644
--- a/pkgs/by-name/un/unsure/package.nix
+++ b/pkgs/by-name/un/unsure/package.nix
@@ -8,8 +8,6 @@ buildDartApplication (finalAttrs: {
   pname = "unsure";
   version = "0.5.0-unstable-2026-11-12";
 
-  strictDeps = true;
-
   src = fetchFromGitHub {
     owner = "filiph";
     repo = "unsure";
