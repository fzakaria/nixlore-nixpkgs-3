From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] iptsd: 3.1.1 -> 3.1.2
Date: Mon, 21 Dec 2026 21:34:57 +0000
Message-ID: <605724.patch.daf7ea6456a8@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/daf7ea6456a8ec931ab41dcf8c71c43f1ec4b829
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linux-surface/iptsd/compare/v3.1.1...v3.1.2

Changelog: https://github.com/linux-surface/iptsd/releases/tag/v3.1.2
---
 pkgs/by-name/ip/iptsd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/iptsd/package.nix b/pkgs/by-name/ip/iptsd/package.nix
index 6cb57be2d5eb..35e0f2de9876 100644
--- a/pkgs/by-name/ip/iptsd/package.nix
+++ b/pkgs/by-name/ip/iptsd/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iptsd";
-  version = "3.1.1";
+  version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "linux-surface";
     repo = "iptsd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NoqHESTMXyIC9K2ZLzau8ZTdGxPW6Jsh0Y/9bQzcqtI=";
+    hash = "sha256-Rfl72QoJgZefuWgY5qnJicKLqQbHYAhk+G23Er+fSRY=";
   };
 
   nativeBuildInputs = [
