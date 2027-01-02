From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tremotesf: 2.11.0 -> 2.11.1
Date: Sat, 02 Jan 2027 06:17:06 +0000
Message-ID: <610449.patch.62c8ef9c873d@nixpkgs.nixlore.dev>
In-Reply-To: <610449@nixpkgs.nixlore.dev>
References: <610449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610449/commits/62c8ef9c873db804c54df84d8846e74f5f505292
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tremotesf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tremotesf/package.nix b/pkgs/by-name/tr/tremotesf/package.nix
index bfd5af503ede..ea39131c3ad0 100644
--- a/pkgs/by-name/tr/tremotesf/package.nix
+++ b/pkgs/by-name/tr/tremotesf/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tremotesf";
-  version = "2.11.0";
+  version = "2.11.1";
 
   src = fetchFromGitHub {
     owner = "equeim";
     repo = "tremotesf2";
     tag = finalAttrs.version;
-    hash = "sha256-X/QgDG7SjIHXYXwCFJGIp/kts1UnD7G/2kW2YbTN5BQ=";
+    hash = "sha256-aa1gsRhnGyqUkuL9NVhRrxonBbP6BEwBonpOTvpkdrg=";
     # We need this for src/libtremotesf
     fetchSubmodules = true;
   };
