From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanboard: 1.2.58 -> 1.2.60
Date: Tue, 22 Dec 2026 11:27:24 +0000
Message-ID: <605957.patch.41177e04bed7@nixpkgs.nixlore.dev>
In-Reply-To: <605957@nixpkgs.nixlore.dev>
References: <605957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605957/commits/41177e04bed7e44255d49f3fb725ec45339b43d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanboard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kanboard/package.nix b/pkgs/by-name/ka/kanboard/package.nix
index 70b19ff4442f..69316affcea9 100644
--- a/pkgs/by-name/ka/kanboard/package.nix
+++ b/pkgs/by-name/ka/kanboard/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kanboard";
-  version = "1.2.58";
+  version = "1.2.60";
 
   src = fetchFromGitHub {
     owner = "kanboard";
     repo = "kanboard";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KLuaisx2DmAl2zpSgiv+AjP36+CtnBV91U33J5q1VHg=";
+    hash = "sha256-CVNWHLtBFcOvY2ZF5uRsz6Vgi00ezPhAsHT3qXkUWPA=";
   };
 
   # CVE-2026-56774 / NIXPKGS-2026-2001: scope remember-me session removal to
