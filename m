From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 26.12.01.03 -> 26.12.14.03
Date: Mon, 14 Dec 2026 21:12:27 +0000
Message-ID: <602493.patch.83064dd5a0c2@nixpkgs.nixlore.dev>
In-Reply-To: <602493@nixpkgs.nixlore.dev>
References: <602493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602493/commits/83064dd5a0c2e52074a8367cd5698dc0457e445f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 77c4074662a8..44c905678cfc 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -22,9 +22,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "26.12.01.03";
-  buildId = "6031"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "5004e667c4a513073f0e3b3eb869f7664c57587f";
+  version = "26.12.14.03";
+  buildId = "6084"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "9baa94339a95a50cbce55ba9ceb005b8d80b09c0";
   fullVersion = "${version}-nixos-${buildId}-${builtins.substring 0 5 rev}";
 in
 buildDotnetModule {
@@ -38,7 +38,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-Y7SRk9eHdsprkDDjllvdfkeSLYjHBPmEk0VIpcbEb6E=";
+    hash = "sha256-XhK94hc7HzAXStZ/u9xButcAAq+FpeytUL/8kxnmcjU=";
   };
 
   nativeBuildInputs = [
