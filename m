From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-unstable-bin: 1.17.1+20261210gita821b3141 -> 1.17.1+20261221git6099fb8ac
Date: Mon, 21 Dec 2026 18:05:11 +0000
Message-ID: <605632.patch.60a2e1e95b50@nixpkgs.nixlore.dev>
In-Reply-To: <605632@nixpkgs.nixlore.dev>
References: <605632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605632/commits/60a2e1e95b502986b280d6210f3fde556b518b0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable-bin/package.nix b/pkgs/by-name/re/renode-unstable-bin/package.nix
index 2b60d37b4a77..0b76792d9856 100644
--- a/pkgs/by-name/re/renode-unstable-bin/package.nix
+++ b/pkgs/by-name/re/renode-unstable-bin/package.nix
@@ -6,11 +6,11 @@
 renode-bin.overrideAttrs (
   finalAttrs: _: {
     pname = "renode-unstable";
-    version = "1.17.1+20261210gita821b3141";
+    version = "1.17.1+20261221git6099fb8ac";
 
     src = fetchurl {
       url = "https://builds.renode.io/renode-${finalAttrs.version}.linux.tar.gz";
-      hash = "sha256-OlC47MzBVp6MSfsf4sRjqytqUzRPnb7Z6ugXHfAOCDQ=";
+      hash = "sha256-bLCZ8x0pDvG7UjEw1p+XAUh7mR5QA+lCxgQ3Q63rZOo=";
     };
 
     passthru.updateScript = ./update.sh;
