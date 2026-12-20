From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypnotix: 5.12 -> 5.13
Date: Sun, 20 Dec 2026 08:49:30 +0000
Message-ID: <604986.patch.a8421c0e5a04@nixpkgs.nixlore.dev>
In-Reply-To: <604986@nixpkgs.nixlore.dev>
References: <604986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604986/commits/a8421c0e5a04098ee2c017712bee101a8413fc61
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linuxmint/hypnotix/compare/5.12...5.13

Changelog: https://github.com/linuxmint/hypnotix/blob/5.13/debian/changelog
---
 pkgs/by-name/hy/hypnotix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hypnotix/package.nix b/pkgs/by-name/hy/hypnotix/package.nix
index 0d0d3367e93f..4f79f7d27ed5 100644
--- a/pkgs/by-name/hy/hypnotix/package.nix
+++ b/pkgs/by-name/hy/hypnotix/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypnotix";
-  version = "5.12";
+  version = "5.13";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "hypnotix";
     tag = finalAttrs.version;
-    hash = "sha256-uGJcK2kTe85o08QW9YsDHE/3BFP2hf86h4FRULar6Nc=";
+    hash = "sha256-Lj4vobR8ZYi6kyt/dICGIduXY7LdDtN1oN0sQoyMjGc=";
   };
 
   patches = [
