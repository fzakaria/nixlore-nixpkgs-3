From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cowsql: 1.15.9 -> 1.15.10
Date: Tue, 15 Dec 2026 18:53:19 +0000
Message-ID: <602903.patch.9986eb9a6d35@nixpkgs.nixlore.dev>
In-Reply-To: <602903@nixpkgs.nixlore.dev>
References: <602903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602903/commits/9986eb9a6d35d456b1fc26935c913570f5b708d3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cowsql/cowsql/compare/v1.15.9...v1.15.10

Changelog: https://github.com/cowsql/cowsql/releases/tag/v1.15.10
---
 pkgs/by-name/co/cowsql/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cowsql/package.nix b/pkgs/by-name/co/cowsql/package.nix
index d524cd0a16db..9499d4d648b3 100644
--- a/pkgs/by-name/co/cowsql/package.nix
+++ b/pkgs/by-name/co/cowsql/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cowsql";
-  version = "1.15.9";
+  version = "1.15.10";
 
   src = fetchFromGitHub {
     owner = "cowsql";
     repo = "cowsql";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7djVcozWklI/0KhDC20df+H3YQbodUZaXBnQT4Ug8oI=";
+    hash = "sha256-sZ0r6KwVXJtfXuY3kP8ZrSDwm2A89dgJTxKuwar+gpM=";
   };
 
   patches = [
